"""Shared helpers for the companion papers (P2-P5): front matter, numbered references, declarations,
Word->PDF rendering. Each paper keeps its own reference list (Vancouver strings, same format as
manuscript/references.py) and cites with [n] in the order of that list; the build renumbers by first
citation.

Usage in a paper's build.py:

    import sys, os
    sys.path.insert(0, os.path.join(ROOT, "manuscript")); sys.path.insert(0, os.path.join(ROOT, "papers"))
    import common as C
    def body(cite):
        ms = C.new_ms(cite)
        C.front(ms, "Title", "Running title", "Original Software Publication")
        ms.heading("1. Introduction", 1); ms.para("Text [1,2].")
        ...
        return ms
    C.build_numbered(body, REFS, out_docx)
"""
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(ROOT, "manuscript"))

from docx.shared import Cm, Pt                    # noqa: E402

from docxkit import Manuscript                    # noqa: E402
import references as R                            # noqa: E402  (generic citation hooks only)

PENDING = "pending"
OUT_DIR = os.path.join(os.path.dirname(ROOT), "Scopus_papers")
os.makedirs(OUT_DIR, exist_ok=True)


def new_ms(cite=None):
    ms = Manuscript()
    ms.cite = cite
    return ms


def front(ms, title, running, article_type=None, keywords=None):
    if article_type:
        ms.para((article_type, "i"), align="center", indent=False)
    p = ms.para((title, "b"), align="center", indent=False)
    for run in p.runs:
        run.font.size = Pt(14)
    ms.para(("Running title: ", "b"), running, align="center", indent=False)
    ms.para(("[Author names — to be completed]", PENDING), align="center", indent=False)
    ms.para(("[Affiliations — to be completed]", PENDING), align="center", indent=False)
    ms.para(("Corresponding author: ", "b"), ("[name, postal address, e-mail — to be completed]", PENDING),
            align="center", indent=False)
    if keywords:
        ms.para(("Keywords: ", "b"), "; ".join(keywords), indent=False)


def abstract(ms, chunks, heading="Abstract"):
    ms.heading(heading, 1)
    for c in chunks:
        ms.para(*(c if isinstance(c, (list, tuple)) and not (len(c) == 2 and isinstance(c[1], str)
                                                              and c[1] in ("i", "b", "bi", "pending", "hl"))
                  else [c]), indent=False)


def elsevier_declarations(ms, data_text, extra=None):
    """Elsevier back matter (CRediT, competing interests, data availability, generative-AI declaration)."""
    def item(head, *txt):
        ms.para((head, "b"), *txt, indent=False)

    ms.heading("CRediT authorship contribution statement", 1)
    ms.para(("[To be completed with CRediT roles, e.g. Conceptualization, Methodology, Software, "
             "Formal analysis, Writing – original draft.]", PENDING), indent=False)
    ms.heading("Declaration of competing interest", 1)
    ms.para(("[To be completed. Declare any relationship with HISKY Medical Technologies or other "
             "elastography manufacturers. If none, use: ‘The authors declare that they have no known competing "
             "financial interests or personal relationships that could have appeared to influence the work "
             "reported in this paper.’]", PENDING), indent=False)
    ms.heading("Data availability", 1)
    ms.para(*data_text, indent=False)
    ms.heading("Declaration of generative AI and AI-assisted technologies in the writing process", 1)
    ms.para(("[To be completed according to the journal’s policy: ‘During the preparation of this work the "
             "authors used [tool] in order to [reason]. After using this tool/service, the authors reviewed "
             "and edited the content as needed and take full responsibility for the content of the "
             "publication.’]", PENDING), indent=False)
    ms.heading("Acknowledgements", 1)
    ms.para(("[Funding sources and acknowledgements — to be completed.]", PENDING), indent=False)
    for head, txt in (extra or []):
        ms.heading(head, 1)
        ms.para(*txt, indent=False)


def build_numbered(body, refs, out_path, check_unused=True):
    """Two-pass build: record order of first citation, then renumber and append the reference list."""
    order = []
    body(R.recorder(order))
    ms = body(R.renumberer(order))
    unused = [i for i in range(1, len(refs) + 1) if i not in order]
    if unused and check_unused:
        print("WARNING: references never cited:", unused)
    bad = [i for i in order if i > len(refs)]
    if bad:
        raise ValueError(f"citations to non-existent references: {bad}")
    ms.heading("References", 1)
    ms.cite = None
    for k, i in enumerate(order, 1):
        p = ms.para(f"[{k}] {refs[i - 1]}", indent=False, align="left")
        p.paragraph_format.line_spacing = 1.15
        p.paragraph_format.left_indent = Cm(0.8)
        p.paragraph_format.first_line_indent = Cm(-0.8)
    ms.save(out_path)
    print("saved", out_path)
    return ms


def to_pdf(docx_path, pdf_path=None):
    """Render with Microsoft Word (COM). Returns the PDF path."""
    pdf_path = pdf_path or os.path.splitext(docx_path)[0] + ".pdf"
    ps = (f"$w = New-Object -ComObject Word.Application; $w.Visible = $false; "
          f"$d = $w.Documents.Open('{os.path.abspath(docx_path)}', $false, $true); "
          f"$d.SaveAs([ref] '{os.path.abspath(pdf_path)}', [ref] 17); $d.Close($false); "
          f"try {{ $w.Quit() }} catch {{}}")
    subprocess.run(["powershell", "-NoProfile", "-Command", ps], check=False)
    return pdf_path


def pdf_pages_png(pdf_path, out_dir, dpi=70):
    """Rasterise each PDF page (PyMuPDF) for visual checking. Returns the list of PNG paths."""
    import pymupdf as fitz
    os.makedirs(out_dir, exist_ok=True)
    doc = fitz.open(pdf_path)
    paths = []
    for i, page in enumerate(doc, 1):
        p = os.path.join(out_dir, f"page-{i:02d}.png")
        page.get_pixmap(dpi=dpi).save(p)
        paths.append(p)
    return paths


def contact_sheet(pdf_path, out_png, pages=None, cols=4, dpi=55):
    """Tile PDF pages into one image for quick visual checks."""
    import pymupdf as fitz
    from PIL import Image
    doc = fitz.open(pdf_path)
    idx = pages or range(len(doc))
    ims = []
    for i in idx:
        pm = doc[i].get_pixmap(dpi=dpi)
        ims.append(Image.frombytes("RGB", (pm.width, pm.height), pm.samples))
    w, h = ims[0].size
    rows = (len(ims) + cols - 1) // cols
    sheet = Image.new("RGB", (cols * w, rows * h), "white")
    for k, im in enumerate(ims):
        sheet.paste(im, ((k % cols) * w, (k // cols) * h))
    sheet.save(out_png)
    return out_png
