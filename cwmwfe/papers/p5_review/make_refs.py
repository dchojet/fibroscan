"""Builds refs.py (REFS + KEYS) and refs_audit.json from the verification cache (_verify_cache.json).

Every entry below was looked up on Crossref (title / first author / year / journal checked) and, where available,
its abstract retrieved from PubMed (or Crossref / Semantic Scholar).  Vancouver strings are re-used verbatim from
manuscript/references.py when the DOI is already there; otherwise they are assembled from PubMed esummary
(authors, NLM journal abbreviation) and Crossref (volume, issue, full page range).
Run:  .venv/Scripts/python papers/p5_review/make_refs.py
"""
import json
import os
import re
import sys
import time
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "manuscript"))
import references as R0  # noqa: E402  (existing, already-verified list; read only)

CACHE = json.load(open(os.path.join(HERE, "_verify_cache.json"), encoding="utf-8"))

# key: (doi, claims supported in the review -- only what the abstract (or, if none, the title) states)
ENTRIES = {
    # ---------------- clinical context, guidelines
    "sandrin2003": ("10.1016/j.ultrasmedbio.2003.07.001", "1-D TE uses ultrasound (5 MHz) and a low-frequency (50 Hz) elastic wave; reproducible (standardised CV 3%) in 106 HCV patients; AUROC 0.88 (>=F2) and 0.99 (F4)."),
    "castera2008": ("10.1016/j.jhep.2008.02.008", "Review: TE rapid, reproducible; failure in around 5% of cases, mainly obese patients."),
    "easl2021": ("10.1016/j.jhep.2021.05.025", "EASL 2021 clinical practice guideline update on non-invasive tests (context citation)."),
    "shiina2015": ("10.1016/j.ultrasmedbio.2015.03.009", "WFUMB basic principles and terminology of elastography; shear-wave methods report stiffness from propagation speed."),
    "ferraioli2015": ("10.1016/j.ultrasmedbio.2015.03.007", "WFUMB liver guideline: reproducibility, results and limitations of each technique analysed."),
    "ferraioli2018": ("10.1016/j.ultrasmedbio.2018.07.008", "WFUMB 2018 update of liver elastography guidelines."),
    "bamber2013": ("10.1055/s-0033-1335205", "EFSUMB technical guideline: physical principles, artefacts, optimisation of technique."),
    "dietrich2017": ("10.1055/s-0043-103952", "EFSUMB 2017 liver update: basic principles, technique, reporting, artefacts."),
    "barr2015": ("10.1148/radiol.2015150619", "SRU consensus conference statement on liver elastography."),
    "barr2020": ("10.1148/radiol.2020192437", "SRU update: QIBA efforts decreased between-system variability; vendor-neutral 'rule of four' for ARFI techniques."),
    "friedrich2008": ("10.1053/j.gastro.2008.01.034", "Meta-analysis of 50 studies: mean AUROC 0.84, 0.89, 0.94 for significant fibrosis, severe fibrosis, cirrhosis."),
    "eddowes2019": ("10.1053/j.gastro.2019.01.042", "NAFLD (450 patients, 7 UK centres): LSM AUROC 0.77-0.89; probe type and steatosis did not affect LSM."),
    "imajo2022": ("10.1016/j.cgh.2020.12.016", "MRE vs VCTE vs 2D-SWE in 231 NAFLD patients; intra/inter-observer reproducibility higher for MRE than VCTE and 2D-SWE."),
    "mueller2010": ("10.2147/HMER.S7394", "Review: LS raised by inflammation, congestion (venous pressure), cholestasis, infiltration; must be interpreted in clinical context."),
    "millonig2008": ("10.1002/hep.22577", "Extrahepatic cholestasis raises liver stiffness irrespective of fibrosis; falls after biliary drainage."),
    "millonig2010": ("10.1016/j.jhep.2009.11.018", "Liver stiffness directly influenced by central venous pressure (pig model and heart-failure patients)."),
    "arena2008": ("10.1002/hep.22007", "Acute viral hepatitis increases LSM above fibrosis cut-offs; decreases with aminotransferases."),
    "sasso2010": ("10.1016/j.ultrasmedbio.2010.07.005", "CAP: ultrasonic attenuation measurement guided by vibration-controlled transient elastography (VCTE)."),
    "bastard2018": ("10.1016/j.ultrasmedbio.2018.03.028", "Spleen-dedicated FibroScan examination, validated in simulation and phantoms; better detection of large varices than standard examination."),
    "stefanescu2020": ("10.1111/liv.14228", "Spleen-dedicated 100 Hz examination (SSM@100Hz) vs standard 50 Hz; 50 Hz has a 75 kPa ceiling; success rate 92.5% vs 76.0%."),
    "myers2012": ("10.1002/hep.24624", "XL probe in BMI>=28: failure 1.1% vs 16% (M); reliable 73% vs 50%; unreliable defined by <10 valid, IQR/M>30%, success<60%."),
    "durango2013": ("10.2147/HMER.S45234", "XL vs M: agreement better in phantoms than patients; XL ~20% lower LS in humans (skin-capsule distance, steatosis); M smaller IQR."),
    "xu2019": ("10.1016/j.dld.2019.02.009", "FibroTouch vs FibroScan vs biopsy (435 CLD patients): similar AUROC; rho 0.85 between devices."),
    "serra2020": ("10.2147/HMER.S245455", "FibroTouch vs FibroScan (39 patients + phantoms): r=0.91; larger variation and mean 3.1 kPa overestimation with FibroTouch."),
    "bota2013": ("10.1111/liv.12240", "Meta-analysis ARFI vs TE: unreliable measurements 6.6% (TE) vs 2.1% (ARFI); similar diagnostic performance."),
    # ---------------- physics of TE / probe
    "sandrin2002": ("10.1109/58.996561", "1-D TE probe: vibrator and transducer combined; transducer acts as piston while acquiring pulse-echo lines."),
    "catheline1999a": ("10.1121/1.426907", "Biases of velocity/attenuation from reflected waves, piston-size diffraction and low-frequency compressional wave; transient excitation avoids them."),
    "catheline1999b": ("10.1109/58.775668", "Directivity of a point-source vibrator: two lobes near 35 degrees; impact of near field on shear-wave generation."),
    "sandrin2004": ("10.1121/1.1635412", "Green's function analysis: coupling term and very-near-field region (amplitude ~1/r); should be used to compensate diffraction/coupling in TE."),
    "catheline2004": ("10.1121/1.1815075", "TE in 20-1000 Hz: Voigt model fits better; plane-wave Helmholtz inversion works but fails for non-plane waves; inverse problem must include diffraction."),
    "gennisson2003": ("10.1121/1.1579008", "TE at 50-150 Hz; rod source generates polarised shear waves; anisotropy (slow/fast waves) in muscle."),
    "brum2012": ("10.1109/TUFFC.2012.2248", "1DTE on thin plates: no dispersive effects observed; speed retrieved by time-of-flight; compared with SSI."),
    "zhao2017": ("10.1371/journal.pone.0170073", "TE viscoelastic index (attenuation fitting coefficient) from FE model; 99 CHB patients; better discrimination of early fibrosis than LSM."),
    "parker2019": ("10.1088/1361-6560/ab453d", "Many rheological models exist; argues for consensus on model choice beyond best fit."),
    "nightingale2015": ("10.1109/TUFFC.2014.006653", "Group SWS vs phase velocity c(200 Hz) and dispersion slope in 135 NAFLD patients; optimal SWS thresholds frequency-dependent (1.8 to 3.3 m/s over 0-400 Hz)."),
    "chen2004": ("10.1121/1.1739480", "Speed from phase shift over distance at multiple frequencies; dispersion fitted to obtain elasticity and viscosity."),
    "chen2009": ("10.1109/TUFFC.2009.1005", "SDUV: speed at multiple frequencies from phase difference between two locations; solves for elasticity and viscosity."),
    "deffieux2009": ("10.1109/TMI.2008.925077", "Shear-wave spectroscopy: dispersion curves 75-600 Hz via phase-difference algorithm; plane waves limit diffraction."),
    "rouze2018": ("10.1109/TUFFC.2018.2815505", "Group speeds from displacement, velocity and acceleration signals characterise viscoelastic materials via lookup tables."),
    "budelli2017": ("10.1088/1361-6560/62/1/91", "Radiation-force shear waves are not plane; diffraction correction needed to estimate attenuation (storage/loss moduli)."),
    "asemani2026": ("10.1177/01617346251367763", "Practical issues (background motion, baseline drift, limited time window) degrade spectral estimates; time-domain energy approach for attenuation."),
    "morr2022": ("10.1097/RLI.0000000000000862", "Liquid PAAm phantom mimicking liver stiffness dispersion; characterised frequency bandwidth of clinical devices incl. FibroScan; aim: cross-device standardisation."),
    # ---------------- SWEI / ARFI transferable
    "sarvazyan1998": ("10.1016/S0301-5629(98)00110-0", "SWEI: shear waves remotely induced by radiation force of a focused beam."),
    "nightingale2001": ("10.1121/1.1378344", "ARFI remote palpation: radiation-force displacements tracked by correlation-based methods."),
    "bercoff2004": ("10.1109/TUFFC.2004.1295425", "Supersonic shear imaging with ultrafast imaging (5000 frames/s); inversion algorithms map elasticity."),
    "palmeri2008": ("10.1016/j.ultrasmedbio.2007.10.009", "Time-to-peak displacement outside region of excitation used to estimate SWS, robust to poor displacement SNR; validated in FEM; in vivo liver."),
    "palmeri2005": ("10.1109/TUFFC.2005.1561624", "FEM model of tissue response to impulsive radiation force, validated with phantoms."),
    # ---------------- displacement estimation & noise
    "loupas1995": ("10.1109/58.393110", "Title only: 2-D autocorrelation axial velocity estimator."),
    "walker1995": ("10.1109/58.365243", "Title only: fundamental limit on delay estimation with partially correlated speckle signals."),
    "viola2003": ("10.1109/TUFFC.2003.1197962", "Time-delay estimators compared with the CRLB; close to bound at high SNR/correlation; diverge as conditions degrade."),
    "pinton2006": ("10.1109/TUFFC.2006.1642509", "Small-displacement tracking: bias and jitter vs noise, bandwidth, kernel size etc.; Loupas autocorrelator performs as well as NCC, faster."),
    "ashikuzzaman2024": ("10.1109/TUFFC.2024.3410671", "Review of displacement tracking: cross-correlation, block matching, model-based, energy-based and deep-learning methods."),
    "deng2016": ("10.1109/TUFFC.2016.2524260", "Eight system-dependent error sources: arrival-time noise, speckle bias, hardware fluctuation, aberration -> variance; PRF, beamforming, sound-speed mismatch -> bias."),
    "alvarenga2026": ("10.1016/j.ultras.2025.107891", "Uncertainty budget for ARFI SWS on research system in phantoms (displacement estimator, speckle, temperature); expanded uncertainty 8%."),
    # ---------------- time-of-flight
    "wiseman2020": ("10.1121/10.0001813", "TOF errors in Kelvin-Voigt simulations: TTP on displacements fine without noise; cross-correlation on displacements more robust with noise and viscosity."),
    "rouze2010": ("10.1109/TUFFC.2010.1740", "Radon-sum TOF: sum displacement along trajectories; robust to outliers; agreement with RANSAC r>0.99 phantoms, 0.91 in vivo liver."),
    "wang2010": ("10.1016/j.ultrasmedbio.2010.02.007", "RANSAC for TOF SWS robust to gross outliers; 123 patient livers; 19 without propagation; better than OLS for fibrosis staging."),
    "fischler1981": ("10.1145/358669.358692", "RANSAC model fitting tolerant to gross errors."),
    "klein2012": ("10.1088/0031-9155/57/8/2151", "TE arrival-time algorithm: cross-correlation with reference trace; pulse decorrelates (spreading); allowing reference to spread improves results."),
    "rosen2018": ("10.1109/TUFFC.2018.2811738", "Fourier-domain shift matching TOF: similar to Radon sum; 2-D FT diverged at low signal quality while FDSM stayed in agreement with Radon."),
    "amador2017": ("10.1109/TUFFC.2017.2652143", "Spatiotemporal peak and thresholding motion search improve precision and success rate vs TTP (phantoms, 14 healthy subjects)."),
    "rouze2012": ("10.1109/TUFFC.2012.2377", "Reflections distort wave shape; leading-edge arrival estimators better; kernel size trades accuracy vs resolution."),
    "zhao2011": ("10.1016/j.ultrasmedbio.2011.07.012", "TOF SWS biases depend on transducer, depth and lateral tracking range."),
    "hollender2015": ("10.1109/TUFFC.2014.006400", "All pairwise time delays as an overdetermined linear system with optional regularisation; better CNR/resolution than linear regression."),
    "deffieux2011": ("10.1109/TUFFC.2011.2052", "Reflected waves cause TOF artefacts; directional filter separates forward and backward waves."),
    # ---------------- phase / model / inverse
    "kijanka2019": ("10.1109/TMI.2018.2874545", "Local phase velocity imaging in frequency domain at single frequency/band."),
    "bernal2011": ("10.1121/1.3533735", "2-D FFT (k-space) modal analysis of space-time signal to obtain dispersion curves."),
    "audiere2014": ("10.1109/TMI.2014.2311374", "FibroScan SWPM (depth-time displacement map from 1-D RF correlation); ML estimate vs Green's functions with depth-varying attenuation and delay; assumes DOP=UBA; evaluated in FE simulation and phantoms."),
    "ji2003": ("10.1088/0266-5611/19/6/051", "Title only: interior elastodynamics inverse problem for SWS reconstruction in TE."),
    "mclaughlin2006a": ("10.1088/0266-5611/22/2/018", "Title only: SWS recovery in TE and supersonic imaging using propagating fronts."),
    "mclaughlin2006b": ("10.1088/0266-5611/22/2/019", "Title only: level-set based inversion of arrival times for TE/SSI."),
    "park2009": ("10.1080/17415970802358371", "Title only: finite-element formulation for shear modulus reconstruction in TE."),
    "doyley2012": ("10.1088/0031-9155/57/3/R35", "Review of inverse approaches; issues: ill-posedness, better forward models."),
    "oliphant2001": ("10.1002/1522-2594(200102)45:2<299::AID-MRM1039>3.0.CO;2-O", "Algebraic inversion needs sufficient SNR in displacement and its second derivatives; attenuation more noise sensitive."),
    "papazoglou2008": ("10.1088/0031-9155/53/12/005", "Algebraic Helmholtz inversion; result depends on SNR and discretisation; required pixels per wavelength depends on noise."),
    "barbone2010": ("10.1002/nme.2760", "Adjoint-weighted variational formulation; graceful performance in noise."),
    "honarvar2016": ("10.1088/0031-9155/61/8/3026", "Direct vs iterative FEM inversion; data resolution and excitation frequency critical."),
    "fovargue2018": ("10.1016/j.media.2017.12.005", "Local divergence-free FE reconstruction for robust MRE stiffness; sensitivity/robustness to noise assessed."),
    "reinbold2020": ("10.1103/PhysRevE.101.010203", "Weak formulation avoids derivative evaluation on noisy data in PDE identification."),
    "messenger2021": ("10.1016/j.jcp.2021.110525", "Weak SINDy for PDEs: weak form gives robustness to noise; convolutional weak form via FFT."),
    "hansen1982": ("10.2307/1912775", "Title only: large-sample properties of GMM estimators."),
    # ---------------- machine learning
    "wang2024": ("10.1016/j.ultras.2024.107358", "First DL for shear-wave trajectory detection on TE wave-propagation maps; Transformer+Hough (TEHT); 68 patients; R2 0.967 for velocity vs manual reference."),
    "tehrani2025": ("10.1109/TUFFC.2025.3561599", "Supervised DL trained on simulations may fail on real data; unsupervised physics-inspired loss using real data; phantoms and in vivo liver of two subjects."),
    "ahmed2021": ("10.1016/j.ultras.2020.106283", "DSWE-Net: deep network reconstructs Young's modulus maps from single-push ARF velocity data."),
    "murphy2018": ("10.1002/mrm.27019", "Neural-network inversion for MRE trained on model-based patterns; performed as well or better than direct inversion in simulations."),
    "yin2024": ("10.1109/TMI.2023.3338178", "SWENet: PINN encoding governing equations as losses to infer heterogeneous shear moduli."),
    "xie2024": ("10.1016/j.ultrasmedbio.2024.08.004", "SELFNet: PINN with Fourier features denoises displacement and learns shear modulus."),
    "bustin2025": ("10.1016/j.media.2025.103642", "ElastoNet: NN-based MRE inversion with uncertainty quantification maps via evidential deep learning."),
    # ---------------- statistics, metrology, UQ
    "efron1979": ("10.1214/aos/1176344552", "Bootstrap introduced for estimating sampling distributions."),
    "bland1986": ("10.1016/S0140-6736(86)90837-8", "Title only: statistical methods for assessing agreement between two methods of clinical measurement."),
    "raunig2015": ("10.1177/0962280214537344", "QIB technical performance: linearity and bias, repeatability, reproducibility; methods and study designs."),
    "kessler2015": ("10.1177/0962280214537333", "QIB terminology adapted from standards bodies."),
    "sullivan2015": ("10.1148/radiol.2015142202", "Metrology standards for QIBs; technical performance in reference objects/subjects under controlled conditions."),
    "obuchowski2015": ("10.1177/0962280214537390", "QIB algorithm comparison: designs with true value (phantoms, digital reference images), with reference standard, without reference standard."),
    "gneiting2007": ("10.1198/016214506000001437", "Title only: strictly proper scoring rules for probabilistic prediction and estimation."),
    "kaipio2007": ("10.1016/j.cam.2005.09.027", "Title only: discretisation, model reduction and inverse crimes in statistical inverse problems."),
    # ---------------- validation, phantoms, reference standards
    "oudry2009a": ("10.1016/j.ultrasmedbio.2009.01.012", "Copolymer-in-oil phantoms stable over time; mechanical and acoustic properties mimic soft tissue."),
    "oudry2009b": ("10.1002/jmri.21929", "19 phantoms measured by FibroScan and MRE: r2=0.93, no evidence of systematic difference."),
    "hall2013": ("10.1109/ULTSYM.2013.0103", "Title only: RSNA/QIBA shear wave speed as a biomarker for liver fibrosis staging."),
    "palmeri2021": ("10.1002/jum.15609", "QIBA phantoms: between-system SWS 95% CI +/-9.6% (elastic) and +/-15.3% (viscoelastic); more consistent in elastic phantoms."),
    "kishimoto2022": ("10.1007/s10396-022-01190-x", "Viscoelastic phantom across six SWE systems, TE and MRE: SWE SWS 31.5% higher than TE (M probe); SWS increases with shear-wave frequency."),
    "yin2007": ("10.1016/j.cgh.2007.06.012", "MRE for hepatic fibrosis: stiffness increased systematically with fibrosis stage."),
    "regev2002": ("10.1111/j.1572-0241.2002.06038.x", "Needle biopsy has high sampling error; paired right/left lobe biopsies in 124 HCV patients."),
    # ---------------- reliability criteria
    "boursier2013": ("10.1002/hep.25993", "1165 patients: usual criteria (>=10 valid, >=60% success, IQR/M<=0.30) not more accurate (85.8% vs 81.5%, P=0.082); median and IQR/M independent predictors; new categories very reliable/reliable/poorly reliable."),
    "lucidarme2009": ("10.1002/hep.22748", "IQR/M associated with discordance; most discriminant cut-off 0.21; success rate not a factor of accuracy."),
    "castera2010": ("10.1002/hep.23425", "13,369 exams: failure 3.1%, unreliable 15.8% (definitions <10 valid, IQR/LSM>30%, success<60%); BMI, operator experience; uninterpretable in nearly one in five."),
    "schwabl2015": ("10.1111/liv.12623", "New criteria increase accurate measurements (83.2% vs 71.6%) without affecting diagnostic performance for cirrhosis/PHT."),
    "fraquelli2007": ("10.1136/gut.2006.111302", "Inter-observer ICC 0.98; reduced reproducibility with BMI>25, steatosis, low fibrosis stage."),
    "vuppalanchi2018": ("10.1002/hep.29489", "992 NAFLD patients, FibroScan 502 Touch M+/XL+: failure 3.2%, unreliable 3.9%; significant disagreement between back-to-back readings 18% for LSM."),
}

ABBR = {  # NLM abbreviations for items without a PubMed record
    "Inverse Problems": "Inverse Probl", "Inverse Problems in Science and Engineering": "Inverse Probl Sci Eng",
    "Journal of Computational and Applied Mathematics": "J Comput Appl Math", "Econometrica": "Econometrica",
    "IEEE Transactions on Ultrasonics, Ferroelectrics and Frequency Control": "IEEE Trans Ultrason Ferroelectr Freq Control",
    "IEEE Transactions on Sonics and Ultrasonics": "IEEE Trans Sonics Ultrason",
    "Journal of the American Statistical Association": "J Am Stat Assoc",
    "The Annals of Statistics": "Ann Stat", "Communications of the ACM": "Commun ACM",
}


OVERRIDE = {  # hand-corrected strings (fields checked against Crossref/PubMed records)
    "mueller2010": "Mueller S, Sandrin L. Liver stiffness: a novel parameter for the diagnosis of liver disease. Hepat Med. "
                   "2010;2:49–67. doi:10.2147/HMER.S7394.",
    "durango2013": "Durango E, Dietrich C, Seitz HK, Kunz CU, Pomier-Layrargues GT, Duarte-Rojo A, et al. Direct comparison "
                   "of the FibroScan XL and M probes for assessment of liver fibrosis in obese and nonobese patients. Hepat "
                   "Med. 2013;5:43–52. doi:10.2147/HMER.S45234.",
    "bland1986": "Bland JM, Altman DG. Statistical methods for assessing agreement between two methods of clinical "
                 "measurement. Lancet. 1986;327(8476):307–310. doi:10.1016/S0140-6736(86)90837-8.",
    "loupas1995": "Loupas T, Powers JT, Gill RW. An axial velocity estimator for ultrasound blood flow imaging, based on a "
                  "full evaluation of the Doppler equation by means of a two-dimensional autocorrelation approach. IEEE "
                  "Trans Ultrason Ferroelectr Freq Control. 1995;42(4):672–688. doi:10.1109/58.393110.",
    "walker1995": "Walker WF, Trahey GE. A fundamental limit on delay estimation using partially correlated speckle "
                  "signals. IEEE Trans Ultrason Ferroelectr Freq Control. 1995;42(2):301–308. doi:10.1109/58.365243.",
    "hall1997": "Hall TJ, Bilgen M, Insana MF, Krouskop TA. Phantom materials for elastography. IEEE Trans Ultrason "
                "Ferroelectr Freq Control. 1997;44(6):1355–1365. doi:10.1109/58.656639.",
    "efron1979": "Efron B. Bootstrap methods: another look at the jackknife. Ann Stat. 1979;7(1):1–26. "
                 "doi:10.1214/aos/1176344552.",
    "gneiting2007": "Gneiting T, Raftery AE. Strictly proper scoring rules, prediction, and estimation. J Am Stat Assoc. "
                    "2007;102(477):359–378. doi:10.1198/016214506000001437.",
    "kasai1985": "Kasai C, Namekawa K, Koyano A, Omoto R. Real-time two-dimensional blood flow imaging using an "
                 "autocorrelation technique. IEEE Trans Sonics Ultrason. 1985;32(3):458–464. doi:10.1109/T-SU.1985.31615.",
}


def existing(doi):
    for s in R0.REFS:
        if doi.lower() in s.lower():
            return s
    return None


def esummary(pmids):
    out = {}
    for i in range(0, len(pmids), 100):
        chunk = pmids[i:i + 100]
        u = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi?db=pubmed&retmode=json&id=" + ",".join(chunk)
        res = json.loads(urllib.request.urlopen(urllib.request.Request(u, headers={"User-Agent": "ref-verifier/1.0"}),
                                                timeout=60).read())["result"]
        out.update({k: res[k] for k in chunk})
        time.sleep(0.5)
    return out


def pages(p):
    return (p or "").replace("-", "–")


def clean_title(t):
    t = re.sub(r"<[^>]+>", "", t).replace("&amp;", "&").replace("&lt;", "<").replace("&gt;", ">")
    t = re.sub(r"\s+", " ", t).strip().rstrip(".")
    return t


def build():
    pm = esummary([CACHE[d]["pmid"] for d, _ in ENTRIES.values() if CACHE[d].get("pmid")])
    refs, keys, audit = [], [], []
    for k, (doi, claim) in ENTRIES.items():
        rec = CACHE[doi]
        cr = rec["cr"]
        s = OVERRIDE.get(k) or existing(doi)
        if s is None:
            if rec.get("pmid"):
                e = pm[rec["pmid"]]
                au = [a["name"] for a in e["authors"] if a.get("authtype", "Author") == "Author"]
                title = clean_title(e["title"])
                jour = e["source"].replace(".", "")
            else:
                au = cr["authors"]
                title = clean_title(cr["title"])
                jour = ABBR.get(cr["journal"].replace("&amp;", "&"), cr["journal"])
            a = ", ".join(au[:6]) + (", et al" if len(au) > 6 else "")
            vol = cr.get("volume") or ""
            vol = vol.replace("Volume ", "")
            iss = f"({cr['issue'].lstrip('0')})" if cr.get("issue") else ""
            pg = pages(cr.get("page"))
            if k == "kasai1985":
                pg = "458–464"
            loc = f"{vol}{iss}:{pg}" if vol else pg
            if "ULTSYM" in doi:
                s = f"{a}. {title}. In: {cr['journal']}. {cr['year']}:{pg}. doi:{doi}."
            else:
                s = f"{a}. {title}. {jour}. {cr['year']};{loc}. doi:{doi}."
        ab = rec.get("abstract") or cr.get("cr_abstract") or ""
        if rec.get("pmid") and ab:
            paras = [p.strip() for p in re.split(r"\n\s*\n", ab)]
            paras = [p for p in paras if not p.startswith(("Author information", "DOI:", "PMID:", "Copyright"))]
            ab = max(paras, key=len) if paras else ""
        ab = re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", ab))
        refs.append(s)
        keys.append(k)
        audit.append(dict(n=len(refs), key=k, doi=doi, crossref_title=clean_title(cr["title"]),
                          first_author=cr["first_author"], year=cr["year"], journal=cr["journal"].replace("&amp;", "&"),
                          pmid=rec.get("pmid"),
                          abstract_excerpt_used=(ab[:600] + ("..." if len(ab) > 600 else "")) if ab else
                          "(no abstract available; cited for the topic stated in its title only)",
                          claims_supported=claim))
    with open(os.path.join(HERE, "refs.py"), "w", encoding="utf-8") as f:
        f.write('"""P5 review reference list (Vancouver). Generated by make_refs.py from Crossref/PubMed records;\n'
                'all entries verified (see refs_audit.json). Cite in the text with [@key]; build.py maps keys to numbers."""\n\n')
        f.write("KEYS = " + json.dumps(keys, indent=1) + "\n\nREFS = [\n")
        for k, s in zip(keys, refs):
            f.write(f"    # {k}\n    {json.dumps(s, ensure_ascii=False)},\n")
        f.write("]\n")
    json.dump(audit, open(os.path.join(HERE, "refs_audit.json"), "w", encoding="utf-8"), indent=1, ensure_ascii=False)
    print(len(refs), "references written")


if __name__ == "__main__":
    build()
