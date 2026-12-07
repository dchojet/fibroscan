"""Fetch abstracts (and titles) of all cited DOIs for the external-source overlap check.

Only public DOIs are sent (OpenAlex, then Semantic Scholar for gaps).  Output: papers/_abstracts.json
Usage: python papers/fetch_abstracts.py dois.txt
"""
import json
import os
import sys
import time
import urllib.parse
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "_abstracts.json")
UA = {"User-Agent": "overlap-check/1.0 (research script)"}


def get(url):
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.loads(r.read().decode("utf-8"))


def inv(ix):
    if not ix:
        return ""
    pos = sorted((p, w) for w, ps in ix.items() for p in ps)
    return " ".join(w for _, w in pos)


def main():
    dois = [d.strip().lower() for d in open(sys.argv[1], encoding="utf-8") if d.strip()]
    res = json.load(open(OUT, encoding="utf-8")) if os.path.exists(OUT) else {}
    todo = [d for d in dois if d not in res or not res[d].get("abstract")]
    for i in range(0, len(todo), 40):
        chunk = todo[i:i + 40]
        f = "doi:" + "|".join(chunk)
        url = "https://api.openalex.org/works?per-page=50&select=doi,title,abstract_inverted_index&filter=" + \
              urllib.parse.quote(f, safe=":|/")
        try:
            js = get(url)
        except Exception as e:                       # noqa: BLE001
            print("openalex error", e)
            continue
        for w in js.get("results", []):
            d = (w.get("doi") or "").lower().replace("https://doi.org/", "")
            res[d] = dict(title=w.get("title") or "", abstract=inv(w.get("abstract_inverted_index")), src="openalex")
        time.sleep(1)
    for d in dois:
        if res.get(d, {}).get("abstract"):
            continue
        try:
            js = get(f"https://api.semanticscholar.org/graph/v1/paper/DOI:{urllib.parse.quote(d, safe='/')}"
                     "?fields=title,abstract")
            if js.get("abstract"):
                res[d] = dict(title=js.get("title") or "", abstract=js["abstract"], src="s2")
            else:
                res.setdefault(d, dict(title=js.get("title") or "", abstract="", src="none"))
        except Exception as e:                       # noqa: BLE001
            res.setdefault(d, dict(title="", abstract="", src=f"err:{e}"))
        time.sleep(1.2)
    json.dump(res, open(OUT, "w", encoding="utf-8"), indent=1)
    have = sum(1 for d in dois if res.get(d, {}).get("abstract"))
    print(f"abstracts: {have}/{len(dois)}")
    print("missing:", [d for d in dois if not res.get(d, {}).get("abstract")])


if __name__ == "__main__":
    main()
