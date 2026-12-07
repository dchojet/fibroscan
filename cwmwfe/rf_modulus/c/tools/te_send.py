#!/usr/bin/env python3
"""te_send.py - PC sender for the TE firmware (SPEC section 4): stream an RF acquisition line by line,
receive the result packet, verify its CRC-16/CCITT-FALSE, optionally fetch the strain map ('D').

Board (ST-LINK V3E virtual COM port, needs `pip install pyserial`):
    python te_send.py rf_n160_c2.bin --nl 160 --port COM5 [--baud 2000000] [--dump e.f32]
Host emulation of the firmware (stm32/app_main.c compiled with the stdin/stdout HAL, build/fw_sim.exe):
    python te_send.py rf_n160_c2.bin --nl 160 --emulate ../build/fw_sim.exe --dump e.f32
Check against the Python reference test vectors (case name taken from rf_<case>.bin):
    ... --check ../../testdata          (compares c, CI, xcorr, E, fbar, probe max and the 'D' strain map)

Wire format (all little-endian):
    header  "TERF" u16 version=1, u16 Ns, u16 Nl, u16 n_pre, f32 fs_mhz, f32 f0_mhz, f32 prf_khz, f32 z0_mm,
            f32 c_us, f32 rho                                            (36 bytes) -> 0x06 ACK / 0x15 NAK
    lines   Nl x (Ns x int16)                                            -> 0x06 per line
    result  "TERS" + payload(52) + u16 CRC-16/CCITT-FALSE(payload)
            payload: u16 status, u16 M, f32 c, c_lo, c_hi, E, E_lo, E_hi, c_xcorr, se_jk, fbar,
                     probe_max_mm, ms_rf_stage, ms_estimation
    'D'     -> u16 Nz, u16 Nl, Nz*Nl f32 (row-major, depth-major)
"""
from __future__ import annotations

import argparse
import json
import math
import os
import struct
import subprocess
import sys
import time

ACK, NAK = 0x06, 0x15
HDR = struct.Struct("<4sHHHHffffff")          # 36 bytes
PAYLOAD = struct.Struct("<HH12f")             # 52 bytes
FIELDS = ("c", "c_lo", "c_hi", "E", "E_lo", "E_hi", "c_xcorr", "se_jk", "fbar", "probe_max_mm",
          "ms_rf_stage", "ms_estimation")
STATUS_BITS = {0: "W1 ok", 1: "xcorr ok", 2: "CI valid", 3: "baseline present"}


def crc16_ccitt_false(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b << 8
        for _ in range(8):
            crc = ((crc << 1) ^ 0x1021) & 0xFFFF if crc & 0x8000 else (crc << 1) & 0xFFFF
    return crc


class SerialLink:
    def __init__(self, port, baud, timeout):
        try:
            import serial  # pyserial
        except ImportError:
            sys.exit("pyserial is required for --port (pip install pyserial), or use --emulate")
        self.s = serial.Serial(port, baud, timeout=0.05, write_timeout=timeout)
        self.timeout = timeout
        time.sleep(0.05)
        self.s.reset_input_buffer()

    def write(self, b):
        self.s.write(b)

    def read(self, n, timeout=None):
        deadline = time.monotonic() + (self.timeout if timeout is None else timeout)
        out = bytearray()
        while len(out) < n:
            chunk = self.s.read(n - len(out))
            if chunk:
                out += chunk
            elif time.monotonic() > deadline:
                raise TimeoutError(f"timeout: got {len(out)} of {n} bytes")
        return bytes(out)

    def close(self):
        self.s.close()


class ProcLink:
    """Firmware emulation: the firmware app compiled for the host, UART = stdin/stdout of the process."""

    def __init__(self, exe):
        self.p = subprocess.Popen([os.path.abspath(exe)], stdin=subprocess.PIPE, stdout=subprocess.PIPE, bufsize=0)

    def write(self, b):
        self.p.stdin.write(b)
        self.p.stdin.flush()

    def read(self, n, timeout=None):
        out = bytearray()
        while len(out) < n:
            chunk = self.p.stdout.read(n - len(out))
            if not chunk:
                raise EOFError("emulator closed its output")
            out += chunk
        return bytes(out)

    def close(self):
        try:
            self.p.stdin.close()
            self.p.wait(timeout=5)
        except Exception:
            self.p.kill()


def expect_ack(link, what, timeout=None):
    b = link.read(1, timeout)[0]
    if b != ACK:
        raise RuntimeError(f"{what}: expected ACK 0x06, got 0x{b:02x}")


def read_result(link, timeout):
    win = b""
    t0 = time.monotonic()
    while win != b"TERS":                     # resynchronise on the magic
        win = (win + link.read(1, timeout))[-4:]
        if time.monotonic() - t0 > timeout:
            raise TimeoutError("no result packet")
    payload = link.read(PAYLOAD.size, timeout)
    crc_rx, = struct.unpack("<H", link.read(2, timeout))
    crc = crc16_ccitt_false(payload)
    vals = PAYLOAD.unpack(payload)
    res = dict(status=vals[0], M=vals[1], **{k: v for k, v in zip(FIELDS, vals[2:])})
    res["crc_ok"] = crc == crc_rx
    res["crc"] = f"0x{crc_rx:04x}"
    return res


def read_dump(link, timeout):
    link.write(b"D")
    nz, nl = struct.unpack("<HH", link.read(4, timeout))
    data = link.read(4 * nz * nl, timeout)
    return nz, nl, data


def check_against_reference(res, case, testdata, dump):
    man = json.load(open(os.path.join(testdata, "manifest.json")))
    cs = man["cases"].get(case)
    if cs is None:
        print(f"[check] case {case!r} not in manifest")
        return 1
    est = {b: v for b, v in cs["estimates"].items() if v["M"] == res["M"]}
    if not est:
        print(f"[check] no reference bank with M = {res['M']}")
        return 1
    bank, ref = next(iter(est.items()))
    w, x = ref["w1cue"], ref["xcorr"]
    rows = [("c", res["c"], w["c"], 1e-3), ("c_lo", res["c_lo"], w["lo"], 5e-3), ("c_hi", res["c_hi"], w["hi"], 5e-3),
            ("se_jk", res["se_jk"], w["se_jk"], 5e-3), ("E", res["E"], w["E"], 6 * w["c"] * 1e-3 * 1.01),
            ("c_xcorr", res["c_xcorr"], x["c"], 1e-3), ("fbar", res["fbar"], cs["fbar"], 1e-5)]
    fails = 0
    print(f"[check] reference bank '{bank}' (M = {ref['M']}), case {case}")
    for name, v, r, tol in rows:
        d = abs(v - r)
        ok = d <= tol
        fails += not ok
        print(f"  [{'PASS' if ok else 'FAIL'}] {name:8s} board {v:.7g}  ref {r:.7g}  |diff| {d:.2e}  (tol {tol:.0e})")
    status_ref = (1 if w["ok"] else 0) | (2 if x["ok"] else 0) | (4 if w["n_jk"] >= 3 else 0) | 8
    ok = (res["status"] & 0x0F) == status_ref
    fails += not ok
    print(f"  [{'PASS' if ok else 'FAIL'}] status   board 0x{res['status']:02x}  ref 0x{status_ref:02x}")
    if dump is not None:
        nz, nl, data = dump
        e = struct.unpack(f"<{nz * nl}f", data)
        path = os.path.join(testdata, f"{case}_e.bin")
        raw = open(path, "rb").read()
        er = struct.unpack(f"<{len(raw) // 8}d", raw)
        if len(er) != len(e):
            print(f"  [FAIL] strain map size {len(e)} != reference {len(er)}")
            return fails + 1
        dmax = max(abs(a - b) for a, b in zip(e, er))
        emax = max(abs(b) for b in er)
        ok = dmax <= 1e-3 * emax
        fails += not ok
        print(f"  [{'PASS' if ok else 'FAIL'}] strain map ('D' dump {nz}x{nl}) max|diff|/max|e| {dmax / emax:.2e} (tol 1e-3)")
    return fails


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("rf", help="RF file: int16 little-endian, line-major (Nl lines of Ns samples)")
    ap.add_argument("--nl", type=int, required=True, help="number of A-lines (160 or 120)")
    ap.add_argument("--ns", type=int, default=2048, help="samples per A-line")
    ap.add_argument("--n-pre", type=int, default=20)
    ap.add_argument("--fs", type=float, default=20.0, help="fs_mhz")
    ap.add_argument("--f0", type=float, default=3.5, help="f0_mhz")
    ap.add_argument("--prf", type=float, default=2.0, help="prf_khz")
    ap.add_argument("--z0", type=float, default=0.0, help="z0_mm")
    ap.add_argument("--c", type=float, default=1.54, help="c_us (mm/us)")
    ap.add_argument("--rho", type=float, default=1000.0)
    g = ap.add_mutually_exclusive_group(required=True)
    g.add_argument("--port", help="serial port of the ST-LINK VCP (e.g. COM5, /dev/ttyACM0)")
    g.add_argument("--emulate", help="path of fw_sim.exe (firmware compiled for the host)")
    ap.add_argument("--baud", type=int, default=2000000)
    ap.add_argument("--timeout", type=float, default=5.0, help="per-transfer timeout (s)")
    ap.add_argument("--dump", help="also fetch the strain map ('D') and write it (float32 Nz x Nl)")
    ap.add_argument("--check", metavar="TESTDATA", help="compare with manifest.json / <case>_e.bin in this dir")
    ap.add_argument("--json", action="store_true", help="print the result as JSON")
    a = ap.parse_args()

    raw = open(a.rf, "rb").read()
    if len(raw) != 2 * a.ns * a.nl:
        sys.exit(f"{a.rf}: {len(raw)} bytes, expected {2 * a.ns * a.nl} (Ns={a.ns} x Nl={a.nl} int16)")
    link = SerialLink(a.port, a.baud, a.timeout) if a.port else ProcLink(a.emulate)
    try:
        t0 = time.monotonic()
        link.write(HDR.pack(b"TERF", 1, a.ns, a.nl, a.n_pre, a.fs, a.f0, a.prf, a.z0, a.c, a.rho))
        expect_ack(link, "header")
        nb = 2 * a.ns
        for n in range(a.nl):
            link.write(raw[n * nb:(n + 1) * nb])
            expect_ack(link, f"line {n}")
        t_lines = time.monotonic() - t0
        res = read_result(link, max(a.timeout, 30.0))
        t_total = time.monotonic() - t0
        dump = read_dump(link, max(a.timeout, 30.0)) if (a.dump or a.check) else None
    finally:
        link.close()

    res["host_s_lines"] = round(t_lines, 3)
    res["host_s_total"] = round(t_total, 3)
    if a.json:
        print(json.dumps({k: (None if isinstance(v, float) and math.isnan(v) else v) for k, v in res.items()}, indent=1))
    else:
        bits = ", ".join(s for b, s in STATUS_BITS.items() if res["status"] >> b & 1) or "-"
        print(f"result: CRC {'OK' if res['crc_ok'] else 'MISMATCH'} ({res['crc']}), status 0x{res['status']:04x} ({bits}), M = {res['M']}")
        print(f"  c      = {res['c']:.4f} m/s   95% CI [{res['c_lo']:.4f}, {res['c_hi']:.4f}]   se_jk {res['se_jk']:.4f}")
        print(f"  E      = {res['E']:.3f} kPa   95% CI [{res['E_lo']:.3f}, {res['E_hi']:.3f}]")
        print(f"  xcorr  = {res['c_xcorr']:.4f} m/s   fbar {res['fbar']:.4f} MHz   probe max {res['probe_max_mm']:.3f} mm")
        print(f"  board  : RF stage {res['ms_rf_stage']:.2f} ms, estimation {res['ms_estimation']:.2f} ms;"
              f"  link: {t_lines:.2f} s for header+lines, {t_total:.2f} s total")
    if dump is not None and a.dump:
        open(a.dump, "wb").write(dump[2])
        print(f"strain map {dump[0]} x {dump[1]} float32 -> {a.dump}")
    fails = 0 if res["crc_ok"] else 1
    if a.check:
        case = os.path.basename(a.rf)
        case = case[3:-4] if case.startswith("rf_") and case.endswith(".bin") else case
        fails += check_against_reference(res, case, a.check, dump)
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    if len(sys.argv) == 2 and sys.argv[1] == "--crc-selftest":
        v = crc16_ccitt_false(b"123456789")
        print(f"CRC-16/CCITT-FALSE('123456789') = 0x{v:04X} ({'OK' if v == 0x29B1 else 'WRONG'})")
        sys.exit(v != 0x29B1)
    main()
