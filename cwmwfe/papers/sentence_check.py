"""Sentence-length check: every sentence in the five papers must have at most MAX words.

Counts every whitespace-separated token that contains a letter or digit (citations such as "Sandrin et al 2003"
count; bare numeric brackets such as [3] or [3-5] do not).  Covers title, abstract, highlights, body, captions,
table cells and declarations; the reference list is excluded.
Usage: python papers/sentence_check.py [P1 P2 ...] [--max 30] [--list] [--json out.json]
"""
import argparse
import json
import os
import re

import docx

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(os.path.join(HERE, "..", "..", "Scopus_papers"))
PAPERS = {
    "P1": "P1_PMB_CW-MWFE_v5.docx",
    "P1n": "P1_numbered_CW-MWFE_v5.docx",
    "P2": "P2_DataInBrief_TE_simulated_maps.docx",
    "P3": "P3_SoftwareX_cwmwfe.docx",
    "P4": "P4_Ultrasonics_SWS_estimator_benchmark.docx",
    "P5": "P5_Review_SWS_estimation_TE.docx",
}
ABBR = r"(?:e\.g|i\.e|et al|Fig|Figs|Eq|Eqs|Ref|Refs|vs|approx|cf|No|Sect|Tab|Dr|Prof|resp|incl|excl|ca|Vol|pp|St)"
STOP = re.compile(r"^(references|bibliography)\s*$", re.I)


def paragraphs(path):
    d = docx.Document(path)
    for el in d.element.body.iterchildren():
        tag = el.tag.split("}")[1]
        if tag == "p":
            p = docx.text.paragraph.Paragraph(el, d)
            t = p.text.strip()
            if STOP.match(re.sub(r"^[\d.\s]+", "", t)) and len(t) < 30:
                return
            if t:
                yield t
        elif tag == "tbl":
            seen = set()
            for row in docx.table.Table(el, d).rows:
                for c in row.cells:
                    if c._tc in seen:
                        continue
                    seen.add(c._tc)
                    for cp in c.paragraphs:
                        if cp.text.strip():
                            yield cp.text.strip()


def sentences(text):
    t = re.sub(r"\b(" + ABBR + r")\.", lambda m: m.group(1) + "\u2024", text)      # protect abbreviations
    t = re.sub(r"\b([A-Z])\.(?=\s?[A-Z])", "\\1\u2024", t)                           # initials
    parts = re.split(r"(?<=[.!?])\s+(?=[\"'(\[]?[A-Z0-9]|\([a-z](?:\s?[,–-]\s?[a-z])*\)\s)", t)
    return [p.replace("\u2024", ".").strip() for p in parts if p.strip()]


def nwords(s):
    s = re.sub(r"\[\s*\d+(?:\s*[,–-]\s*\d+)*\s*\]", " ", s)
    return sum(1 for w in s.split() if re.search(r"[A-Za-z0-9]", w))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("papers", nargs="*")
    ap.add_argument("--max", type=int, default=30)
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--json")
    a = ap.parse_args()
    keys = a.papers or list(PAPERS)
    rep = {}
    for k in keys:
        long_ = []
        n = 0
        for para in paragraphs(os.path.join(OUT, PAPERS[k])):
            for s in sentences(para):
                n += 1
                w = nwords(s)
                if w > a.max:
                    long_.append((w, s))
        rep[k] = dict(sentences=n, over=len(long_), max=max([w for w, _ in long_], default=0),
                      items=[dict(words=w, text=s) for w, s in long_])
        print(f"{k}: {n} sentences, {len(long_)} over {a.max} words" + (f" (longest {rep[k]['max']})" if long_ else ""))
        if a.list:
            for w, s in long_:
                print(f"   {w:3d}  {s}")
    if a.json:
        json.dump(rep, open(a.json, "w", encoding="utf-8"), indent=1, ensure_ascii=False)


if __name__ == "__main__":
    main()
