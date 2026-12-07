"""Minimal builder for native Word equations (Office Math Markup Language, OMML)."""
from xml.sax.saxutils import escape

M_NS = "http://schemas.openxmlformats.org/officeDocument/2006/math"
W_NS = "http://schemas.openxmlformats.org/wordprocessingml/2006/main"
FONT = '<w:rPr><w:rFonts w:ascii="Cambria Math" w:hAnsi="Cambria Math"/></w:rPr>'


def r(text, sty=None):
    """Math run. sty: None (italic default), 'p' plain/upright, 'b' bold upright, 'bi' bold italic."""
    rpr = f'<m:rPr><m:sty m:val="{sty}"/></m:rPr>' if sty else ""
    return f'<m:r>{rpr}{FONT}<m:t xml:space="preserve">{escape(text)}</m:t></m:r>'


def t(text):
    """Upright text run (operators, function names, numbers, words)."""
    return r(text, "p")


def b(text):
    """Bold upright (vectors / matrices)."""
    return r(text, "b")


def cat(*parts):
    return "".join(parts)


def sub(base, s):
    return f"<m:sSub><m:e>{base}</m:e><m:sub>{s}</m:sub></m:sSub>"


def sup(base, s):
    return f"<m:sSup><m:e>{base}</m:e><m:sup>{s}</m:sup></m:sSup>"


def subsup(base, s, p):
    return f"<m:sSubSup><m:e>{base}</m:e><m:sub>{s}</m:sub><m:sup>{p}</m:sup></m:sSubSup>"


def frac(num, den, linear=False):
    pr = '<m:fPr><m:type m:val="lin"/></m:fPr>' if linear else ""
    return f"<m:f>{pr}<m:num>{num}</m:num><m:den>{den}</m:den></m:f>"


def nary(chr_, body, lo="", hi="", lim_loc="undOvr"):
    hide = ""
    if not lo:
        hide += '<m:subHide m:val="1"/>'
    if not hi:
        hide += '<m:supHide m:val="1"/>'
    return (f'<m:nary><m:naryPr><m:chr m:val="{chr_}"/><m:limLoc m:val="{lim_loc}"/>{hide}</m:naryPr>'
            f"<m:sub>{lo}</m:sub><m:sup>{hi}</m:sup><m:e>{body}</m:e></m:nary>")


def integral2(body, region=""):
    return nary("∬", body, lo=region, lim_loc="subSup")


def summ(body, lo="", hi=""):
    return nary("∑", body, lo, hi)


def sqrt(body):
    return f'<m:rad><m:radPr><m:degHide m:val="1"/></m:radPr><m:deg/><m:e>{body}</m:e></m:rad>'


def paren(body, beg="(", end=")"):
    return f'<m:d><m:dPr><m:begChr m:val="{beg}"/><m:endChr m:val="{end}"/></m:dPr><m:e>{body}</m:e></m:d>'


def func(name, arg):
    return f"<m:func><m:fName>{t(name)}</m:fName><m:e>{arg}</m:e></m:func>"


def limfunc(name, below, arg):
    """argmin / max with a limit below."""
    return (f"<m:func><m:fName><m:limLow><m:e>{t(name)}</m:e><m:lim>{below}</m:lim></m:limLow></m:fName>"
            f"<m:e>{arg}</m:e></m:func>")


def acc(base, chr_="̂"):
    return f'<m:acc><m:accPr><m:chr m:val="{chr_}"/></m:accPr><m:e>{base}</m:e></m:acc>'


def hat(base):
    return acc(base, "̂")


def omath(content):
    return f'<m:oMath xmlns:m="{M_NS}" xmlns:w="{W_NS}">{content}</m:oMath>'
