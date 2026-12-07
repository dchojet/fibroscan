"""Cross-paper text-overlap (text-recycling) check for the five companion papers.

Mimics what similarity checkers (iThenticate/Crossref Similarity Check) flag between documents:
shared word 8-grams.  Reference lists and standard declarations are excluded, as journals exclude them
(or treat them as boilerplate).  Usage:  python papers/overlap_check.py [--min-run 12] [--json out.json]
"""
import argparse
import itertools
import json
import os
import re

import docx

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(os.path.join(HERE, "..", "..", "Scopus_papers"))
PAPERS = {
    "P1": "P1_PMB_CW-MWFE_v5.docx",
    "P2": "P2_DataInBrief_TE_simulated_maps.docx",
    "P3": "P3_SoftwareX_cwmwfe.docx",
    "P4": "P4_Ultrasonics_SWS_estimator_benchmark.docx",
    "P5": "P5_Review_SWS_estimation_TE.docx",
}
STOP_HEADINGS = re.compile(r"^(references|bibliography)\s*$", re.I)
SKIP_HEADINGS = re.compile(r"^(credit|author contributions|declaration|competing|conflict|data availability|"
                           r"acknowledg|funding|ethic|generative ai)", re.I)
N = 8


def doc_text(path):
    d = docx.Document(path)
    body = d.element.body
    out, skipping = [], False
    for el in body.iterchildren():
        tag = el.tag.split("}")[1]
        if tag == "p":
            p = docx.text.paragraph.Paragraph(el, d)
            t = p.text.strip()
            sty = (p.style.name or "").lower() if p.style is not None else ""
            is_head = sty.startswith("heading") or (t and len(t) < 80 and p.runs and all(r.bold for r in p.runs if r.text.strip()))
            if is_head and STOP_HEADINGS.match(re.sub(r"^[\d.\s]+", "", t)):
                break
            if is_head:
                skipping = bool(SKIP_HEADINGS.match(re.sub(r"^[\d.\s]+", "", t)))
            if t and not skipping:
                out.append(t)
        elif tag == "tbl" and not skipping:
            tb = docx.table.Table(el, d)
            for row in tb.rows:
                cells = []
                for c in row.cells:
                    if c.text not in cells:
                        cells.append(c.text)
                out.append(" | ".join(cells))
    return out


def tokens(paras):
    toks, src = [], []
    for i, p in enumerate(paras):
        for w in re.findall(r"[a-z0-9]+(?:[.\-][a-z0-9]+)*", p.lower()):
            toks.append(w)
            src.append(i)
    return toks, src


def grams(toks):
    g = {}
    for i in range(len(toks) - N + 1):
        g.setdefault(tuple(toks[i:i + N]), []).append(i)
    return g


def runs(mask):
    out, i = [], 0
    while i < len(mask):
        if mask[i]:
            j = i
            while j < len(mask) and mask[j]:
                j += 1
            out.append((i, j))
            i = j
        else:
            i += 1
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--min-run", type=int, default=12)
    ap.add_argument("--json")
    a = ap.parse_args()
    D = {}
    for k, f in PAPERS.items():
        paras = doc_text(os.path.join(OUT, f))
        t, s = tokens(paras)
        D[k] = dict(paras=paras, toks=t, src=s, grams=grams(t))
    report = {"n": N, "words": {k: len(v["toks"]) for k, v in D.items()}, "pairs": {}, "total": {}, "passages": []}
    any_mask = {k: [False] * len(v["toks"]) for k, v in D.items()}
    for x, y in itertools.permutations(D, 2):
        A, B = D[x], D[y]
        m = [False] * len(A["toks"])
        for g, pos in A["grams"].items():
            if g in B["grams"]:
                for p in pos:
                    for q in range(p, p + N):
                        m[q] = True
                        any_mask[x][q] = True
        report["pairs"][f"{x}->{y}"] = round(100 * sum(m) / max(1, len(m)), 2)
        if x < y:
            for i, j in runs(m):
                if j - i >= a.min_run:
                    report["passages"].append(dict(a=x, b=y, words=j - i, para=A["src"][i],
                                                   text=" ".join(A["toks"][i:j])))
    for k in D:
        report["total"][k] = round(100 * sum(any_mask[k]) / max(1, len(any_mask[k])), 2)
    report["passages"].sort(key=lambda r: -r["words"])
    print("words:", report["words"])
    print(f"% of each paper's words inside shared {N}-grams (excl. references/declarations)")
    ks = list(D)
    print("from\\to " + " ".join(f"{k:>6}" for k in ks) + "   ANY")
    for x in ks:
        row = [f"{report['pairs'][f'{x}->{y}']:6.2f}" if x != y else "     -" for y in ks]
        print(f"{x:7} " + " ".join(row) + f"  {report['total'][x]:5.2f}")
    print(f"\nShared runs >= {a.min_run} words: {len(report['passages'])}")
    for r in report["passages"]:
        print(f"[{r['a']}~{r['b']}] {r['words']:3d}w  {r['text'][:160]}")
    # external sources: abstracts of every cited work (papers/fetch_abstracts.py)
    absf = os.path.join(HERE, "_abstracts.json")
    if os.path.exists(absf):
        srcs = json.load(open(absf, encoding="utf-8"))
        n_ext = 7
        sg = {}
        for doi, r in srcs.items():
            t, _ = tokens([r.get("abstract", "")])
            for i in range(len(t) - n_ext + 1):
                sg.setdefault(tuple(t[i:i + n_ext]), set()).add(doi)
        print(f"\nExternal check vs {sum(1 for r in srcs.values() if r.get('abstract'))} abstracts of cited works "
              f"(shared {n_ext}-grams)")
        report["external"] = {}
        for k, A in D.items():
            m = [False] * len(A["toks"])
            hit = {}
            for i in range(len(A["toks"]) - n_ext + 1):
                g = tuple(A["toks"][i:i + n_ext])
                if g in sg:
                    for q in range(i, i + n_ext):
                        m[q] = True
                    for doi in sg[g]:
                        hit[doi] = hit.get(doi, 0) + 1
            pct = 100 * sum(m) / max(1, len(m))
            report["external"][k] = dict(pct=round(pct, 2), runs=[])
            print(f"{k}: {pct:.2f} % of words; sources hit: {len(hit)}")
            for i, j in runs(m):
                if j - i >= 8:
                    txt = " ".join(A["toks"][i:j])
                    doi = max(hit, key=lambda d: sum(1 for x in range(i, j - n_ext + 1)
                                                     if d in sg.get(tuple(A["toks"][x:x + n_ext]), ())))
                    report["external"][k]["runs"].append(dict(words=j - i, doi=doi, para=A["src"][i], text=txt))
                    print(f"   {j - i:3d}w  [{doi}]  {txt[:150]}")
    if a.json:
        json.dump(report, open(a.json, "w", encoding="utf-8"), indent=1)


if __name__ == "__main__":
    main()
