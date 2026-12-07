"""Summarises results/sens_raw.jsonl -> results/sens_summary.json (post-hoc sensitivity analysis E4)."""
import json

import numpy as np

from sensitivity import SNRS, VARIANTS

rows = [json.loads(l) for l in open("results/sens_raw.jsonl")]
out = {}
for s in SNRS:
    rs = [r for r in rows if r["snr"] == s]
    err = {}
    for v in VARIANTS:
        e = np.array([100 * (r["R"][v]["c"] / r["c_ref"] - 1) for r in rs])
        cov = np.array([r["R"][v]["lo"] <= r["c_ref"] <= r["R"][v]["hi"] for r in rs
                        if np.isfinite(r["R"][v]["lo"]) and np.isfinite(r["R"][v]["hi"])])
        err[v] = e
        out[f"{v}|{s}"] = dict(n=len(e), bias=float(e.mean()), rmse=float(np.sqrt((e ** 2).mean())),
                              cover=float(100 * cov.mean()) if cov.size else None,
                              M=int(np.median([r["R"][v]["M"] for r in rs])),
                              ms=float(np.median([r["R"][v]["ms"] for r in rs])))
    rng = np.random.default_rng(12345)
    idx = rng.integers(0, len(rs), (2000, len(rs)))
    b = err["frozen"] ** 2
    for v in VARIANTS:
        a = err[v] ** 2
        rat = np.sqrt(a[idx].mean(1) / b[idx].mean(1))
        out[f"{v}|{s}"]["ratio"] = [float(np.sqrt(a.mean() / b.mean())), float(np.percentile(rat, 2.5)),
                                    float(np.percentile(rat, 97.5))]
json.dump(out, open("results/sens_summary.json", "w"), indent=1)
for v in VARIANTS:
    print(f"{v:14s}", "  ".join(f"{s}dB rmse {out[f'{v}|{s}']['rmse']:5.1f} cov {out[f'{v}|{s}']['cover'] or 0:5.1f} "
                                f"ratio {out[f'{v}|{s}']['ratio'][0]:.2f}" for s in SNRS), f"M={out[f'{v}|20']['M']}")
