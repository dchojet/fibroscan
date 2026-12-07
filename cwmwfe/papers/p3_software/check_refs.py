"""Verify every reference of the P3 paper against Crossref (title, year, container) -> results/crossref_check.json.

    .venv\\Scripts\\python papers\\p3_software\\check_refs.py
"""
import difflib
import json
import os
import re
import time
import urllib.parse
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))

import sys  # noqa: E402
sys.path.insert(0, HERE)
from refs import REFS  # noqa: E402


def fetch(doi):
    url = "https://api.crossref.org/works/" + urllib.parse.quote(doi, safe="/:()<>;.-_")
    req = urllib.request.Request(url, headers={"User-Agent": "cwmwfe-reference-check/0.1"})
    for k in range(4):
        try:
            with urllib.request.urlopen(req, timeout=30) as r:
                return json.load(r)["message"]
        except Exception as e:  # noqa: BLE001
            err = e
            time.sleep(2 + 2 * k)
    raise err


def norm(s):
    s = re.sub(r"<[^>]+>", "", s).replace("\u00a0", " ")
    return re.sub(r"[^a-z0-9 ]", "", s.lower().replace("–", " ").replace("-", " "))


def main():
    out = []
    for i, ref in enumerate(REFS, 1):
        m = re.search(r"doi:(\S+)\.$", ref)
        if not m:
            out.append(dict(i=i, ok=False, note="no DOI"))
            continue
        doi = m.group(1)
        try:
            msg = fetch(doi)
        except Exception as e:  # noqa: BLE001
            out.append(dict(i=i, doi=doi, ok=False, note=f"fetch failed: {e}"))
            print(i, "FETCH FAILED", doi, e)
            continue
        title = (msg.get("title") or [""])[0]
        sub = (msg.get("subtitle") or [""])
        full = title + (" " + sub[0] if sub and sub[0] else "")
        year = None
        for k in ("published-print", "issued", "published-online"):
            if msg.get(k, {}).get("date-parts"):
                year = msg[k]["date-parts"][0][0]
                break
        ref_title = ref.split(". ")[1] if ". " in ref else ref
        sim = max(difflib.SequenceMatcher(None, norm(t), norm(ref), autojunk=False).find_longest_match(0, len(norm(t)), 0, len(norm(ref))).size
                  / max(len(norm(t)), 1) for t in (title, full))
        ok = sim > 0.9 and year is not None and str(year) in ref
        out.append(dict(i=i, doi=doi, ok=bool(ok), crossref_title=full, crossref_year=year,
                        container=(msg.get("container-title") or [""])[0], title_overlap=round(sim, 3)))
        print(i, "OK " if ok else "CHECK", year, round(sim, 3), full[:90])
        time.sleep(0.5)
    json.dump(out, open(os.path.join(HERE, "results", "crossref_check.json"), "w"), indent=1, ensure_ascii=False)
    print(sum(o["ok"] for o in out), "/", len(out), "verified")


if __name__ == "__main__":
    main()
