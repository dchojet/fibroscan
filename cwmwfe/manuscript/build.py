"""Builds the manuscript .docx from the results (results/summary.json, verification.json, sens_summary.json).

  python manuscript/build.py            -> Physics in Medicine & Biology format (Harvard references, no highlights)
  python manuscript/build.py numbered   -> numbered references in order of first citation, plus highlights
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
os.chdir(ROOT)

from docx.shared import Cm                          # noqa: E402

from docxkit import Manuscript                      # noqa: E402
import references as R                              # noqa: E402
import sections_a as A                              # noqa: E402
import sections_b as Bsec                           # noqa: E402
from appendix import appendix                       # noqa: E402

STYLE = sys.argv[1] if len(sys.argv) > 1 else "pmb"
S = json.load(open("results/summary.json"))
V = json.load(open("results/verification.json"))


def body(cite):
    ms = Manuscript()
    ms.cite = cite
    A.front_matter(ms, V)
    Bsec.abstract(ms, S, V)
    if STYLE != "pmb":
        A.highlights(ms, Bsec.highlights(S, V))
    A.introduction(ms)
    A.theory(ms)
    A.methods(ms)
    Bsec.results(ms, S, V)
    Bsec.discussion(ms, S, V)
    Bsec.conclusion(ms, S, V)
    Bsec.declarations(ms, STYLE)                   # IOP order: acknowledgements, data statement, appendix
    appendix(ms)
    return ms


if STYLE == "pmb":
    ms = body(R.to_harvard)
    order = R.harvard_order()
else:
    order = []
    body(R.recorder(order))                        # first pass: order of first citation
    ms = body(R.renumberer(order))
    unused = [i for i in range(1, len(R.REFS) + 1) if i not in order]
    if unused:
        print("WARNING: references never cited:", unused)
ms.heading("References", 1)
ms.cite = None                                     # reference entries are printed verbatim
for k, i in enumerate(order, 1):
    txt = R.harvard_entry(i) if STYLE == "pmb" else f"[{k}] {R.REFS[i - 1]}"
    p = ms.para(txt, indent=False, align="left")
    p.paragraph_format.line_spacing = 1.15
    if STYLE == "pmb":                              # hanging indent
        p.paragraph_format.left_indent = Cm(0.6)
        p.paragraph_format.first_line_indent = Cm(-0.6)
if STYLE == "pmb":
    cited = set()
    body(R.recorder(cited_list := []))
    unused = [i for i in range(1, len(R.REFS) + 1) if i not in cited_list]
    if unused:
        print("WARNING: references never cited:", unused)
name = "P1_PMB_CW-MWFE_v5.docx" if STYLE == "pmb" else "P1_numbered_CW-MWFE_v5.docx"
out = os.path.join(os.path.dirname(ROOT), "Scopus_papers", name)
ms.save(out)
print("saved", out)
