"""python-docx helpers: journal-style manuscript formatting, native equations, figures, tables."""
from docx import Document
from docx.enum.section import WD_SECTION
import re

from docx.enum.table import WD_CELL_VERTICAL_ALIGNMENT, WD_TABLE_ALIGNMENT
from docx.enum.text import WD_ALIGN_PARAGRAPH, WD_COLOR_INDEX, WD_LINE_SPACING, WD_TAB_ALIGNMENT
from docx.oxml import OxmlElement, parse_xml
from docx.oxml.ns import qn
from docx.shared import Cm, Pt, RGBColor

import omml as M

BODY_FONT = "Times New Roman"


class Manuscript:
    def __init__(self):
        self.doc = Document()
        self.eq_no = 0
        self.fig_no = 0
        self.tab_no = 0
        sec = self.doc.sections[0]
        sec.page_height, sec.page_width = Cm(29.7), Cm(21.0)
        for side in ("left_margin", "right_margin", "top_margin", "bottom_margin"):
            setattr(sec, side, Cm(2.5))
        self.text_width = Cm(16.0)
        # continuous line numbering (for review)
        ln = OxmlElement("w:lnNumType")
        ln.set(qn("w:countBy"), "1")
        ln.set(qn("w:restart"), "continuous")
        ln.set(qn("w:distance"), "283")
        sec._sectPr.append(ln)
        self._page_numbers(sec)
        st = self.doc.styles["Normal"]
        st.font.name = BODY_FONT
        st.font.size = Pt(12)
        st.element.rPr.rFonts.set(qn("w:eastAsia"), BODY_FONT)
        pf = st.paragraph_format
        pf.line_spacing = 1.5
        pf.space_after = Pt(6)
        for lvl, size in ((1, 13), (2, 12), (3, 12)):
            h = self.doc.styles[f"Heading {lvl}"]
            h.font.name = BODY_FONT
            h.font.size = Pt(size)
            h.font.bold = True
            h.font.italic = lvl == 3
            h.font.color.rgb = RGBColor(0, 0, 0)
            h.element.rPr.rFonts.set(qn("w:eastAsia"), BODY_FONT)
            rf = h.element.rPr.rFonts
            rf.set(qn("w:ascii"), BODY_FONT)
            rf.set(qn("w:hAnsi"), BODY_FONT)
            h.paragraph_format.space_before = Pt(12 if lvl == 1 else 8)
            h.paragraph_format.space_after = Pt(4)
            h.paragraph_format.keep_with_next = True
            h.paragraph_format.line_spacing = 1.5

    # ------------------------------------------------------------ basics
    def _page_numbers(self, sec):
        p = sec.footer.paragraphs[0]
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        run = p.add_run()
        for tag, text in (("begin", None), (None, "PAGE"), ("end", None)):
            if tag:
                el = OxmlElement("w:fldChar")
                el.set(qn("w:fldCharType"), tag)
            else:
                el = OxmlElement("w:instrText")
                el.set(qn("xml:space"), "preserve")
                el.text = text
            run._r.append(el)

    def heading(self, text, level=1):
        return self.doc.add_heading(text, level=level)

    def para(self, *chunks, align=None, indent=True, style=None, space_after=None, keep_next=False):
        """chunks: str, or tuples (text, fmt) with fmt in {'i','b','bi','sup','sub','hl','pending'}."""
        p = self.doc.add_paragraph(style=style)
        if align == "center":
            p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        elif align == "justify" or align is None:
            p.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
        elif align == "left":
            p.alignment = WD_ALIGN_PARAGRAPH.LEFT
        if indent and style is None:
            p.paragraph_format.first_line_indent = Cm(0.6)
        if space_after is not None:
            p.paragraph_format.space_after = Pt(space_after)
        if keep_next:
            p.paragraph_format.keep_with_next = True
        for ch in chunks:
            self._add(p, ch)
        return p

    @staticmethod
    def _minus(text):
        """Hyphen-minus before a digit (negative numbers) -> true minus sign, which does not line-break."""
        return re.sub(r"(?<![\w\d])-(?=\d)", "−", text)

    cite = None          # optional callable converting numbered citations (e.g. to Harvard style)

    def _txt(self, text):
        text = self._minus(text)
        return self.cite(text) if self.cite else text

    def _add(self, p, ch):
        if isinstance(ch, str):
            return p.add_run(self._txt(ch))
        if ch[0] == "__math__":
            p._p.append(parse_xml(M.omath(ch[1])))
            return None
        text, fmt = ch
        text = self._txt(text)
        run = p.add_run(text)
        if "b" in fmt and fmt != "sub" and fmt != "sup":
            run.bold = True
        if "i" in fmt:
            run.italic = True
        if fmt == "sup":
            run.font.superscript = True
        if fmt == "sub":
            run.font.subscript = True
        if fmt in ("hl", "pending"):
            run.font.highlight_color = WD_COLOR_INDEX.YELLOW
        return run

    @staticmethod
    def m(xml):
        """inline math chunk"""
        return ("__math__", xml)

    def equation(self, xml, tag=None):
        if tag is None:
            self.eq_no += 1
            tag = str(self.eq_no)
        # borderless 1x2 table: display-mode equation (full-size fractions) | right-aligned number
        tbl = self.doc.add_table(rows=1, cols=2)
        tbl.alignment = WD_TABLE_ALIGNMENT.CENTER
        tbl.autofit = False
        widths = (Cm(14.4), Cm(1.6))
        for col, w in zip(tbl.columns, widths):
            col.width = w                       # sets w:gridCol, which Word uses for layout
        tblPr = tbl._tbl.tblPr
        lay = OxmlElement("w:tblLayout")
        lay.set(qn("w:type"), "fixed")
        tblPr.append(lay)
        for cell, w in zip(tbl.rows[0].cells, widths):
            cell.width = w
            cell.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.CENTER
        left, right = tbl.rows[0].cells
        pl = left.paragraphs[0]
        pl.paragraph_format.first_line_indent = Cm(0)
        pl.alignment = WD_ALIGN_PARAGRAPH.CENTER
        para = parse_xml(f'<m:oMathPara xmlns:m="{M.M_NS}"><m:oMathParaPr><m:jc m:val="center"/>'
                         f'</m:oMathParaPr></m:oMathPara>')
        para.append(parse_xml(M.omath(xml)))
        pl._p.append(para)
        pr = right.paragraphs[0]
        pr.paragraph_format.first_line_indent = Cm(0)
        pr.alignment = WD_ALIGN_PARAGRAPH.RIGHT
        pr.add_run(f"({tag})")
        return tag

    def bullets(self, items, numbered=False):
        style = "List Number" if numbered else "List Bullet"
        for it in items:
            p = self.doc.add_paragraph(style=style)
            p.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
            if isinstance(it, (list, tuple)) and not (len(it) == 2 and isinstance(it[1], str) and it[1] in
                                                       ("i", "b", "bi", "sup", "sub", "hl", "pending")):
                for ch in it:
                    self._add(p, ch)
            else:
                self._add(p, it)

    # ------------------------------------------------------------ figures & tables
    def figure(self, path, caption, width_cm=16.0):
        self.fig_no += 1
        p = self.doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.keep_with_next = True
        p.add_run().add_picture(path, width=Cm(width_cm))
        c = self.doc.add_paragraph()
        c.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
        c.paragraph_format.line_spacing = 1.15
        r = c.add_run(f"Fig. {self.fig_no}. ")
        r.bold = True
        for ch in caption if isinstance(caption, (list, tuple)) else [caption]:
            run = self._add(c, ch)
            if run is not None:
                run.font.size = Pt(10.5)
        r.font.size = Pt(10.5)
        return self.fig_no

    def table(self, header, rows, caption, col_widths_cm=None, notes=None, font_pt=9.5, left_cols=(0,)):
        self.tab_no += 1
        c = self.doc.add_paragraph()
        c.paragraph_format.keep_with_next = True
        c.paragraph_format.line_spacing = 1.15
        r = c.add_run(f"Table {self.tab_no}. ")
        r.bold = True
        r.font.size = Pt(10.5)
        for ch in caption if isinstance(caption, (list, tuple)) else [caption]:
            run = self._add(c, ch)
            if run is not None:
                run.font.size = Pt(10.5)
        tb = self.doc.add_table(rows=1 + len(rows), cols=len(header))
        tb.alignment = WD_TABLE_ALIGNMENT.CENTER
        tb.style = "Table Grid"
        self._three_line(tb)
        for j, h in enumerate(header):
            self._cell(tb.cell(0, j), h, font_pt, bold=True)
        for i, row in enumerate(rows, start=1):
            for j, v in enumerate(row):
                self._cell(tb.cell(i, j), v, font_pt, align_left=(j in left_cols))
        if col_widths_cm:
            for j, w in enumerate(col_widths_cm):
                for row in tb.rows:
                    row.cells[j].width = Cm(w)
        if notes:
            n = self.doc.add_paragraph()
            n.paragraph_format.line_spacing = 1.15
            for ch in notes if isinstance(notes, (list, tuple)) else [notes]:
                run = self._add(n, ch)
                if run is not None:
                    run.font.size = Pt(9)
        else:
            self.doc.add_paragraph().paragraph_format.space_after = Pt(0)
        return self.tab_no

    def _cell(self, cell, value, font_pt, bold=False, align_left=False):
        cell.text = ""
        p = cell.paragraphs[0]
        p.paragraph_format.line_spacing = 1.0
        p.paragraph_format.space_after = Pt(1)
        p.paragraph_format.first_line_indent = Cm(0)
        p.alignment = WD_ALIGN_PARAGRAPH.LEFT if align_left else WD_ALIGN_PARAGRAPH.CENTER
        chunks = value if isinstance(value, list) else [value if isinstance(value, tuple) else str(value)]
        for ch in chunks:
            run = self._add(p, ch)
            if run is not None:
                run.font.size = Pt(font_pt)
                if bold:
                    run.bold = True

    @staticmethod
    def _three_line(tb):
        """booktabs-like borders: top and bottom rules, rule under the header, no verticals."""
        tblPr = tb._tbl.tblPr
        borders = OxmlElement("w:tblBorders")
        for edge, val in (("top", "single"), ("bottom", "single"), ("left", "nil"), ("right", "nil"),
                          ("insideH", "nil"), ("insideV", "nil")):
            el = OxmlElement(f"w:{edge}")
            el.set(qn("w:val"), val)
            if val == "single":
                el.set(qn("w:sz"), "8")
                el.set(qn("w:color"), "000000")
            borders.append(el)
        tblPr.append(borders)
        for cell in tb.rows[0].cells:
            tcPr = cell._tc.get_or_add_tcPr()
            tcb = OxmlElement("w:tcBorders")
            bt = OxmlElement("w:bottom")
            bt.set(qn("w:val"), "single")
            bt.set(qn("w:sz"), "6")
            bt.set(qn("w:color"), "000000")
            tcb.append(bt)
            tcPr.append(tcb)

    def page_break(self):
        self.doc.add_page_break()

    def save(self, path):
        self.doc.save(path)
