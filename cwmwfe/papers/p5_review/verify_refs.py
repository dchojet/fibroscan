"""Verification helper: fetch Crossref metadata and PubMed / Semantic Scholar abstracts for candidate DOIs.
Writes papers/p5_review/_verify_cache.json (one record per DOI). Generic queries only."""
import json, os, sys, time, re, urllib.request, urllib.parse
HERE = os.path.dirname(os.path.abspath(__file__))
CACHE = os.path.join(HERE, "_verify_cache.json")
UA = {"User-Agent": "ref-verifier/1.0 (python urllib)"}

def get(url, tries=3):
    for k in range(tries):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=30) as r:
                return r.read().decode("utf-8", "replace")
        except Exception as e:
            err = e
            time.sleep(1.5 * (k + 1))
    return None

def crossref(doi):
    s = get("https://api.crossref.org/works/" + urllib.parse.quote(doi))
    if not s: return None
    m = json.loads(s)["message"]
    au = m.get("author", [])
    yr = None
    for key in ("published-print", "issued", "published-online"):
        if m.get(key, {}).get("date-parts") and m[key]["date-parts"][0][0]:
            yr = m[key]["date-parts"][0][0]; break
    return dict(title=(m.get("title") or [""])[0], first_author=(au[0].get("family") or au[0].get("name")) if au else "",
                authors=[(a.get("family", a.get("name", "")) + " " + "".join(x[0] for x in a.get("given", "").replace("-", " ").split() if x)).strip() for a in au],
                year=yr, journal=(m.get("container-title") or [""])[0], volume=m.get("volume"), issue=m.get("issue"),
                page=m.get("page"), cr_abstract=re.sub("<[^>]+>", "", m.get("abstract", "") or ""))

def pubmed(doi):
    s = get("https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi?db=pubmed&retmode=json&term=" + urllib.parse.quote(doi + "[doi]"))
    time.sleep(0.4)
    if not s: return None, None
    ids = json.loads(s)["esearchresult"].get("idlist", [])
    if len(ids) != 1: return None, None
    a = get("https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=pubmed&rettype=abstract&retmode=text&id=" + ids[0])
    time.sleep(0.4)
    return ids[0], a

def s2(doi):
    s = get("https://api.semanticscholar.org/graph/v1/paper/DOI:" + urllib.parse.quote(doi) + "?fields=title,abstract,year")
    time.sleep(1.2)
    if not s: return None
    return json.loads(s).get("abstract")

if __name__ == "__main__":
    dois = [l.strip() for l in open(sys.argv[1], encoding="utf-8") if l.strip() and not l.startswith("#")]
    cache = json.load(open(CACHE, encoding="utf-8")) if os.path.exists(CACHE) else {}
    for d in dois:
        d = d.split()[0]
        if d in cache and cache[d].get("cr"): continue
        cr = crossref(d)
        pmid, ab = pubmed(d) if cr else (None, None)
        abstract = ab
        if cr and not ab and not cr["cr_abstract"]:
            abstract = s2(d)
        cache[d] = dict(cr=cr, pmid=pmid, abstract=abstract)
        print(("OK " if cr else "MISSING ") + d, "|", (cr or {}).get("first_author"), (cr or {}).get("year"),
              "|", ((cr or {}).get("title") or "")[:90], "| abs" if (abstract or (cr or {}).get("cr_abstract")) else "| NOABS", flush=True)
        json.dump(cache, open(CACHE, "w", encoding="utf-8"), indent=1, ensure_ascii=False)
