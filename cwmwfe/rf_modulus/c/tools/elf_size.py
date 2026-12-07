#!/usr/bin/env python3
"""elf_size.py - section/symbol size report for ELF32 little-endian objects (no binutils needed).

    python elf_size.py obj1.o obj2.o ... [--symbols MIN_BYTES] [--md]
    python elf_size.py --map linked.elf          (allocated sections of a linked image with addresses)

Columns: text (.text*, executable), rodata (.rodata*), data (.data*), bss (.bss*), and the custom RAM
sections of the firmware (.axisram_bss, .sram_d2_bss, .dma_buffer). Also checks e_machine = ARM and the
VFP/hard-float ABI flag, and lists symbols >= MIN_BYTES in RAM sections (static buffers).
"""
import struct
import sys

SHF_WRITE, SHF_ALLOC, SHF_EXECINSTR = 0x1, 0x2, 0x4
SHT_NOBITS, SHT_SYMTAB = 8, 2
CUSTOM = (".axisram_bss", ".sram_d2_bss", ".dma_buffer")


def parse(path):
    b = open(path, "rb").read()
    if b[:4] != b"\x7fELF" or b[4] != 1 or b[5] != 1:
        raise ValueError(f"{path}: not an ELF32 little-endian file")
    (e_type, e_machine, _, _, _, e_shoff, e_flags, _, _, _, e_shentsize, e_shnum, e_shstrndx) = \
        struct.unpack_from("<HHIIIIIHHHHHH", b, 16)
    secs = []
    for i in range(e_shnum):
        secs.append(struct.unpack_from("<IIIIIIIIII", b, e_shoff + i * e_shentsize))
    shstr = secs[e_shstrndx]

    def name(off, strsec):
        o = strsec[4] + off
        return b[o:b.index(b"\0", o)].decode()

    out = []
    for i, s in enumerate(secs):
        out.append(dict(idx=i, name=name(s[0], shstr), type=s[1], flags=s[2], addr=s[3], size=s[5], link=s[6]))
    syms = []
    for s in out:
        if s["type"] == SHT_SYMTAB:
            hdr = secs[s["idx"]]
            strsec = secs[hdr[6]]
            for k in range(hdr[5] // 16):
                st_name, st_value, st_size, st_info, st_other, st_shndx = struct.unpack_from("<IIIBBH", b, hdr[4] + 16 * k)
                if st_size and st_shndx < len(out):
                    syms.append((name(st_name, strsec), st_size, out[st_shndx]["name"], st_info & 0xF))
    return dict(machine=e_machine, flags=e_flags, sections=out, symbols=syms)


def classify(sec):
    n, f = sec["name"], sec["flags"]
    if not f & SHF_ALLOC:
        return None
    for c in CUSTOM:
        if n == c or n.startswith(c + "."):
            return c
    if f & SHF_EXECINSTR:
        return "text"
    if sec["type"] == SHT_NOBITS:
        return "bss"
    if f & SHF_WRITE:
        return "data"
    return "rodata"


REGIONS = ((0x00000000, 64 << 10, "ITCM"), (0x08000000, 2 << 20, "FLASH"), (0x20000000, 128 << 10, "DTCM"),
           (0x24000000, 512 << 10, "AXI SRAM (RAM_D1)"), (0x30000000, 288 << 10, "SRAM1-3 (RAM_D2)"),
           (0x38000000, 64 << 10, "SRAM4 (RAM_D3)"))


def show_map(path):
    e = parse(path)
    print(f"{'section':20s} {'address':>10s} {'size':>9s}  region (STM32H743)")
    for s in e["sections"]:
        if s["flags"] & SHF_ALLOC and s["size"] and not s["name"].startswith(".ARM.ex"):
            reg = next((f"{n} (ends 0x{s['addr'] + s['size']:08x} of 0x{a + l:08x})" for a, l, n in REGIONS
                        if a <= s["addr"] < a + l), "?")
            print(f"{s['name']:20s} 0x{s['addr']:08x} {s['size']:9d}  {reg}")


def main():
    if "--map" in sys.argv:
        show_map(sys.argv[sys.argv.index("--map") + 1])
        return
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    md = "--md" in sys.argv
    min_sym = 1024
    if "--symbols" in sys.argv:
        min_sym = int(sys.argv[sys.argv.index("--symbols") + 1])
        args = [a for a in args if a != str(min_sym)]
    cols = ["text", "rodata", "data", "bss"] + list(CUSTOM)
    tot = dict.fromkeys(cols, 0)
    rows, bigs = [], []
    for p in args:
        e = parse(p)
        if e["machine"] != 40:
            print(f"warning: {p}: e_machine {e['machine']} is not ARM (40)")
        hard = bool(e["flags"] & 0x400)        # EF_ARM_ABI_FLOAT_HARD
        r = dict.fromkeys(cols, 0)
        for s in e["sections"]:
            c = classify(s)
            if c:
                r[c] += s["size"]
        for k in cols:
            tot[k] += r[k]
        rows.append((p.replace("\\", "/").split("/")[-1], r, hard, hex(e["flags"])))
        for nm, sz, sec, typ in e["symbols"]:
            c = classify(next(s for s in e["sections"] if s["name"] == sec))
            if c in ("bss", "data") + CUSTOM and sz >= min_sym:
                bigs.append((nm, sz, sec))
    if md:
        print("| object | " + " | ".join(cols) + " | float ABI |")
        print("|---" * (len(cols) + 2) + "|")
        for f, r, hard, fl in rows:
            print(f"| {f} | " + " | ".join(str(r[k]) for k in cols) + f" | {'hard' if hard else 'soft?'} ({fl}) |")
        print("| **total** | " + " | ".join(f"**{tot[k]}**" for k in cols) + " | |")
    else:
        w = max(len(f) for f, *_ in rows) + 2
        print(f"{'object':{w}s}" + "".join(f"{k:>14s}" for k in cols) + "  e_flags")
        for f, r, hard, fl in rows:
            print(f"{f:{w}s}" + "".join(f"{r[k]:14d}" for k in cols) + f"  {fl} ({'hard-float' if hard else 'NOT hard-float'})")
        print(f"{'TOTAL':{w}s}" + "".join(f"{tot[k]:14d}" for k in cols))
    flash = tot["text"] + tot["rodata"] + tot["data"]
    ram = tot["data"] + tot["bss"] + sum(tot[c] for c in CUSTOM)
    print(f"\nflash (text+rodata+data) = {flash} B ({flash / 1024:.1f} KiB);  "
          f"static RAM (data+bss+custom) = {ram} B ({ram / 1024:.1f} KiB)")
    if bigs:
        print(f"\nstatic RAM symbols >= {min_sym} B:")
        for nm, sz, sec in sorted(bigs, key=lambda x: -x[1]):
            print(f"  {nm:24s} {sz:9d} B  ({sz / 1024:7.1f} KiB)  in {sec}")


if __name__ == "__main__":
    main()
