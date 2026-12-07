"""P5 — Narrative/technical review: shear-wave speed estimation in VCTE (target: Ultrasound Med Biol, review).
Run:  .venv/Scripts/python papers/p5_review/build.py
Writes Scopus_papers/P5_Review_SWS_estimation_TE.docx (+ .pdf via Word, + page PNGs for checking)."""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "manuscript"))
sys.path.insert(0, os.path.join(ROOT, "papers"))
sys.path.insert(0, HERE)

import common as C            # noqa: E402
import omml as M              # noqa: E402
from refs import REFS, KEYS   # noqa: E402

FIG = os.path.join(HERE, "figures")
OUT = os.path.join(C.OUT_DIR, "P5_Review_SWS_estimation_TE.docx")
P = C.PENDING
IDX = {k: i + 1 for i, k in enumerate(KEYS)}
KEY_RE = re.compile(r"\[(@[\w]+(?:\s*,\s*@[\w]+)*)\]")


def keys2num(text):
    def rep(m):
        ks = [s.strip()[1:] for s in m.group(1).split(",")]
        missing = [k for k in ks if k not in IDX]
        if missing:
            raise KeyError(f"unknown citation keys {missing}")
        return "[" + ",".join(str(IDX[k]) for k in ks) + "]"
    return KEY_RE.sub(rep, text)


def keep_table_together(ms):
    """Keep caption, header and rows of the last table on one page: rows may not split, every row but the last is
    kept with the next one, and the header row repeats if Word still has to break the table."""
    from docx.oxml import OxmlElement
    from docx.oxml.ns import qn
    tb = ms.doc.tables[-1]
    for i, row in enumerate(tb.rows):
        trPr = row._tr.get_or_add_trPr()
        trPr.append(OxmlElement("w:cantSplit"))
        if i == 0:
            trPr.append(OxmlElement("w:tblHeader"))
        if i < len(tb.rows) - 1:
            for cell in row.cells:
                for p in cell.paragraphs:
                    p.paragraph_format.keep_with_next = True
    _ = qn


def d2(var):
    """∂²var as a single math run sequence (no empty base)."""
    return M.cat(M.sup(M.r("∂"), M.t("2")), M.r(var))


TITLE = ("Shear-wave speed estimation in vibration-controlled transient elastography: estimators, noise and "
         "uncertainty quantification — a review")
RUNNING = "Shear-wave speed estimation in VCTE: a review"
KEYWORDS = ["Transient elastography", "Vibration-controlled transient elastography", "Shear-wave speed",
            "Time-of-flight", "Inverse problems", "Uncertainty quantification", "Liver stiffness",
            "Quality criteria"]

ABSTRACT = (
    "Vibration-controlled transient elastography (VCTE) is a widely used ultrasound method for measuring liver "
    "stiffness. Yet the step that turns a tracked displacement field into a shear-wave speed (the estimator) receives "
    "much less attention than diagnostic cut-offs. This review examines that step. We describe the acquisition chain: "
    "a low-frequency mechanical pulse delivered by the probe, one-dimensional ultrasound tracking and the resulting "
    "depth–time displacement map. Effects that break a simple plane-wave model are also covered: near-field "
    "coupling, diffraction, viscous dispersion and probe geometry. We then group speed estimators into families. "
    "Time-of-flight methods comprise peak picking, cross-correlation, trajectory sums, robust line fitting and "
    "Fourier-domain shift matching. The remaining families are phase-velocity and dispersion methods, "
    "likelihood-based model fitting, inverse-problem and weak-form formulations, and machine learning. Both "
    "VCTE-specific work and transferable methods from radiation-force "
    "shear-wave imaging are covered, and a simulated illustration shows how each family sees the same noisy map. "
    "Clinical quality criteria are reviewed next: the number of valid measurements, the success rate and the "
    "interquartile range to median ratio. We also review the evidence that only some of them relate to diagnostic "
    "accuracy. Uncertainty "
    "quantification is the weakest link: devices report the spread of repeated measurements, not a calibrated interval "
    "for each acquisition, and naive regression intervals under-cover when noise is correlated. We summarise "
    "validation practice: simulation, elastic and viscoelastic phantoms, cross-modality and histological reference "
    "standards, and Quantitative Imaging Biomarkers Alliance methodology. The review closes with open problems: "
    "calibrated per-acquisition uncertainty, viscosity-aware estimation, shared benchmark data and reporting "
    "standards.")


def body(cite):
    ms = C.new_ms(lambda t: cite(keys2num(t)))
    C.front(ms, TITLE, RUNNING, "Review", KEYWORDS)
    C.abstract(ms, [ABSTRACT])
    para, head = ms.para, ms.heading

    # ============================================================== 1. Introduction
    head("1. Introduction", 1)
    para("Transient elastography (TE) was introduced into hepatology as a non-invasive way to quantify liver "
         "fibrosis [@sandrin2002,@sandrin2003]. A probe applies a brief low-frequency mechanical pulse to the skin, and "
         "an ultrasound transducer on the same axis tracks the resulting shear wave as it travels into the liver. The "
         "propagation speed is then converted into a stiffness value in kilopascals [@sandrin2002,@sandrin2003]. In its "
         "first clinical evaluation the measurement was reproducible and agreed well with histological fibrosis stage in "
         "chronic hepatitis C [@sandrin2003]. Subsequent cohorts and meta-analyses established its diagnostic performance across "
         "aetiologies [@castera2008,@friedrich2008,@eddowes2019]. The current commercial implementation, "
         "vibration-controlled transient elastography (VCTE) [@sasso2010], is part of guideline-endorsed algorithms "
         "for staging chronic liver disease [@easl2021,@ferraioli2015,@ferraioli2018,@dietrich2017,@barr2015,@barr2020].")
    para("TE belongs to a wider family of shear-wave methods. In shear-wave elasticity imaging, the shear wave "
         "is generated at a distance by focusing an ultrasound push beam inside the tissue [@sarvazyan1998]. Acoustic radiation "
         "force impulse (ARFI) methods track the resulting displacements with correlation-based ultrasound methods "
         "[@nightingale2001,@palmeri2008]. Supersonic shear imaging uses ultrafast imaging to follow the wave "
         "across a two-dimensional field of view [@bercoff2004]. These methods differ from VCTE in excitation (internal "
         "radiation force rather than an external piston), in geometry (the wave travels across the beam, not along "
         "it) and in frequency content. Their estimation problem is nevertheless the same: recover a propagation "
         "speed from a noisy space–time displacement field. Many of the estimators reviewed below were developed "
         "for these methods and transfer to the 1-D setting with little change.")
    para("Most of the literature on VCTE concerns what to do with the number the device reports: cut-offs, confounders "
         "and clinical pathways. Much less concerns how that number is produced. Several processing steps lie between "
         "the raw radio-frequency (RF) echoes and the reported median stiffness. The chain runs from displacement "
         "estimation, through construction of a depth–time map and choice of a region of interest, to a shear-wave "
         "speed estimator. Each acquisition is then accepted or rejected, and results are aggregated over repeated "
         "acquisitions. Each step adds variance or bias, and the "
         "estimator is the one with the most design freedom. Two devices that track the same wave can report different "
         "speeds simply because they summarise the map differently. Between-system comparisons in phantoms "
         "[@palmeri2021,@kishimoto2022] and device comparisons in patients [@xu2019,@serra2020] make this point "
         "forcefully.")
    para("The estimator also decides what can be said about uncertainty. A clinician sees a median and an "
         "interquartile range (IQR) over about ten acquisitions, and the main reliability rules are built on that "
         "summary [@castera2010,@boursier2013]. No widely used device reports a calibrated confidence interval for "
         "the speed estimated from a single acquisition. Yet such an interval is what a quantitative imaging "
         "biomarker would normally carry [@kessler2015,@raunig2015,@sullivan2015]. Whether an estimator can supply "
         "one depends on whether it rests on an explicit statistical model of the map and its noise.")
    para("This review therefore focuses on the estimator. Section 2 describes the physics and the acquisition chain. "
         "Section 3 covers displacement estimation and noise. Section 4 gives a taxonomy of speed estimators and closes "
         "with a simulated illustration. It covers both VCTE-specific methods and methods developed for acoustic "
         "radiation force (ARFI) and supersonic shear-wave imaging (SWEI) that transfer to the one-dimensional (1-D) "
         "setting. Section 5 reviews clinical quality criteria, Section 6 uncertainty quantification, Section 7 "
         "validation practice, and Section 8 open problems.")
    head("1.1 Scope and approach", 2)
    para("This is a narrative, technical review rather than a systematic review. We searched PubMed and Crossref "
         "with combinations of the terms transient elastography, shear-wave speed, "
         "time-of-flight, phase velocity, inverse problem, uncertainty, reliability criteria, phantom and deep learning. "
         "Citation tracking from guidelines and key methodological papers supplemented the searches. Every cited work was checked "
         "against its Crossref record, and statements about findings are restricted to what the published abstracts "
         "report. Where a work is cited without an accessible abstract, it is cited only for the topic stated in its "
         "title. All figures are original; the quantitative panels are simulations, labelled as such, and are meant "
         "as illustrations, not as a benchmark.")

    # ============================================================== 2. Physics and acquisition chain
    head("2. Physics and the acquisition chain", 1)
    head("2.1 The device and the mechanical pulse", 2)
    para("In 1-D TE the vibrator and the ultrasound transducer form a single probe. The transducer sits on the axis "
         "of the vibrator and itself acts as the piston that launches the shear wave while it acquires pulse-echo lines "
         "[@sandrin2002]. The original clinical device used a 5 MHz ultrasound transducer and a 50 Hz low-frequency "
         "pulse [@sandrin2003]. A transient (short-pulse) excitation was chosen deliberately. With continuous "
         "low-frequency vibration, measured velocity and attenuation are biased by waves reflected at boundaries, by "
         "diffraction from a finite piston and by interference with a low-frequency compressional wave [@catheline1999a]. A "
         "transient excitation lets these effects be separated in time [@catheline1999a]. Spleen-dedicated examinations "
         "have since been developed, including one that uses a 100 Hz pulse [@bastard2018,@stefanescu2020]. The standard 50 Hz examination has an upper "
         "measurement limit of 75 kPa, which affects spleen measurements [@bastard2018,@stefanescu2020]. Other "
         "manufacturers have produced 1-D TE devices whose liver stiffness values correlate with, but are not "
         "identical to, those of the original system [@xu2019,@serra2020].")
    head("2.2 From RF lines to a depth–time map", 2)
    para("Successive RF lines acquired at a high repetition rate are compared to estimate axial tissue displacement "
         "(or its time derivative) as a function of depth and time. The result is a two-dimensional shear-wave "
         "propagation map, sometimes displayed as a strain or strain-rate image. In this map the shear wave appears as an "
         "inclined band whose slope is the inverse of the propagation speed [@audiere2014]. Fig. 1 shows a simulated "
         "example. The speed is estimated within a depth window placed in the liver, below the skin and subcutaneous "
         "tissue. Fig. 1A shows the geometry, Fig. 1B the displacement map with the true trajectory, and Fig. 1C traces at "
         "four depths with their noise-free counterparts.")
    ms.figure(os.path.join(FIG, "fig1_acquisition.png"), [
        "VCTE acquisition and the depth–time map (simulated illustration). (A) Schematic. The probe’s vibrator "
        "launches a single low-frequency pulse, and the transducer on the same axis acquires A-lines at high repetition "
        "rate. The speed is estimated inside a depth window (ROI) in the liver. (B) Simulated axial displacement "
        "u(z, t) for a plane elastic wave (c = 2 m/s, one-cycle 50 Hz source) with correlated, depth-dependent "
        "additive noise. The signal-to-noise ratio is 15 dB in the ROI. Dashed lines mark the ROI, and the dotted line "
        "marks the true trajectory t = z/c. (C) Traces at 30, 40, 50 and 60 mm (solid) and the noise-free signal (dotted). "
        "Geometry, sampling and noise parameters are illustrative assumptions, not a device specification."], 16.0)
    para("The simplest model is a plane shear wave travelling along the beam axis z in a homogeneous, isotropic, "
         "linear elastic medium. The displacement then obeys the 1-D wave equation and is a delayed copy of the source "
         "waveform s(t):")
    ms.equation(M.cat(
        M.frac(d2("u"), M.cat(M.r("∂"), M.sup(M.r("t"), M.t("2")))),
        M.t(" = "), M.sup(M.r("c"), M.t("2")),
        M.frac(d2("u"), M.cat(M.r("∂"), M.sup(M.r("z"), M.t("2")))),
        M.t(",      "), M.r("u"), M.paren(M.cat(M.r("z"), M.t(","), M.r("t"))), M.t(" = "),
        M.r("s"), M.paren(M.cat(M.r("t"), M.t(" − "), M.frac(M.r("z"), M.r("c"), linear=True)))))
    para("and, for an incompressible medium of density ρ, Young’s modulus is ", ms.m(M.cat(
        M.r("E"), M.t(" = 3"), M.r("ρ"), M.sup(M.r("c"), M.t("2")))),
         ". The quadratic relation means that a relative error ε in speed becomes roughly 2ε in stiffness, which "
         "matters when uncertainty is discussed in kilopascals. Guidelines and reviews give the general framework "
         "and terminology [@shiina2015,@bamber2013].")
    head("2.3 Departures from the plane-wave model", 2)
    para(("Near field, diffraction and coupling. ", "b"),
         "The wave launched by a finite piston at the skin is not plane. A point-source vibrator has a directivity "
         "pattern with two strong lobes and a non-negligible near field [@catheline1999b]. A Green’s-function analysis of "
         "transient radiation [@sandrin2004] identified a coupling term and a very-near-field region in which the "
         "amplitude varies as 1/r. Its authors concluded that these effects should be compensated in TE. In practice, "
         "the depth window is placed away from the source, and model-based estimators can include geometric spreading "
         "and depth-varying attenuation explicitly [@audiere2014]. A related assumption is that the shear pulse "
         "travels along the imaging beam. The maximum-likelihood estimator of Audière et al. "
         "showed very high agreement when the two coincide [@audiere2014]. This implies that misalignment is a "
         "potential source of bias.")
    para(("Viscosity and dispersion. ", "b"),
         "Soft tissue is viscoelastic, so the phase velocity depends on frequency and the pulse changes shape as it "
         "travels. In TE experiments on phantoms and muscle in the 20–1000 Hz range, the Voigt model described the "
         "data better than the other simple model tested [@catheline2004]. For a Kelvin–Voigt medium with shear "
         "modulus μ and shear viscosity η, the phase velocity at angular frequency ω is")
    ms.equation(M.cat(
        M.r("c"), M.paren(M.r("ω")), M.t(" = "),
        M.sqrt(M.frac(M.cat(M.t("2"), M.paren(M.cat(M.sup(M.r("μ"), M.t("2")), M.t(" + "), M.sup(M.r("ω"), M.t("2")),
                                                       M.sup(M.r("η"), M.t("2"))))),
                      M.cat(M.r("ρ"), M.paren(M.cat(M.r("μ"), M.t(" + "),
                                                    M.sqrt(M.cat(M.sup(M.r("μ"), M.t("2")), M.t(" + "),
                                                                 M.sup(M.r("ω"), M.t("2")),
                                                                 M.sup(M.r("η"), M.t("2")))))))))))
    para("so an estimator that reports one number reports a speed weighted by the frequency content of the pulse "
         "and by its own processing. Time-of-flight (TOF) estimators based on different features of the waveform "
         "(peak displacement, peak velocity or cross-correlation) respond differently to viscosity and noise "
         "[@wiseman2020]. Group speeds measured from displacement, velocity and acceleration differ in a viscoelastic "
         "material, and these differences can be used to estimate material parameters [@rouze2018]. "
         "Frequency matters clinically too. In 135 patients with non-alcoholic fatty liver disease (NAFLD), the optimal "
         "speed thresholds for advanced fibrosis increased from 1.8 to 3.3 m/s over a 0–400 Hz shear-wave frequency "
         "range [@nightingale2015]. In a viscoelastic phantom, speeds from six commercial radiation-force systems "
         "were on average 31.5% higher than the TE value obtained with the M probe [@kishimoto2022]. In the same "
         "study, measured speed increased with shear-wave frequency across modalities. Several groups have extracted "
         "viscosity-related indices from TE data, for example an attenuation fitting coefficient derived with a "
         "finite-element model and tested in 99 patients with chronic hepatitis B [@zhao2017]. The choice of "
         "rheological model is not settled [@parker2019].")
    para(("Anisotropy, layers and boundaries. ", "b"),
         "A rod source in TE produces polarised shear waves, and slow and fast shear waves were observed in muscle "
         "[@gennisson2003]. In thin layered media, 1-D TE retrieved the shear speed by TOF without observable "
         "dispersion, whereas a radiation-force method in the same plates had to model guided (Lamb) waves "
         "[@brum2012]. Reflections at stiffness interfaces distort the wave shape and confuse arrival-time "
         "estimation [@rouze2012,@deffieux2011]. Directional filters separating forward- and backward-travelling "
         "waves reduce such artefacts [@deffieux2011].")
    head("2.4 Probe types", 2)
    para("Probe choice changes the acquisition, not only the cut-off. An XL probe intended for patients with obesity "
         "was compared with the M probe in patients with a body mass index (BMI) of 28 kg/m² or more [@myers2012]. Failure fell "
         "from 16% with the M probe to 1.1% with the XL probe, and reliable examinations rose from 50% to 73% "
         "[@myers2012]. In a direct comparison, the two probes agreed better in copolymer phantoms than in "
         "patients. In humans the XL probe gave about 20% lower stiffness values, which the authors attributed to "
         "skin–capsule distance and steatosis, and the M probe gave a smaller relative IQR [@durango2013]. In contrast, a "
         "multicentre NAFLD study found no association between probe type and liver stiffness measurement (LSM) "
         "[@eddowes2019]. Taken together, these results suggest that probe geometry and "
         "depth interact with the estimator. They would do so through the near field, the attenuation of the tracking "
         "signal and the frequency content of the wave. Generalising an estimator across probes is therefore a validation problem in "
         "its own right.")

    # ============================================================== 3. Displacement estimation and noise
    head("3. Displacement estimation and noise sources", 1)
    para("The speed estimator never sees the shear wave directly; it sees a displacement estimate produced by "
         "speckle tracking. Phase-shift (autocorrelation) estimators descend from Doppler blood-flow imaging "
         "[@loupas1995], and correlation-based time-delay estimators from the wider signal-processing "
         "literature. Delay estimation from partially correlated speckle has a fundamental lower limit "
         "[@walker1995]. Under high signal-to-noise ratio (SNR), high correlation and large kernels, the common "
         "estimators come close to the Cramér–Rao bound, but they diverge as conditions degrade [@viola2003]. For "
         "small displacements, the bias and jitter of normalised cross-correlation and of the Loupas autocorrelator "
         "depend on noise, bandwidth, kernel size and interpolation. In that study the Loupas estimator performed as "
         "well as normalised cross-correlation at much lower computational cost [@pinton2006]. A recent review "
         "covers block-matching, model-based, energy-based and deep-learning trackers [@ashikuzzaman2024].")
    para("From the speed estimator’s point of view, four properties of the tracking noise matter. (i) ",
         ("Correlation. ", "i"),
         "Displacements are estimated with overlapping kernels in depth and from overlapping frames in time, so errors "
         "are correlated along both axes; band-limited filtering adds further correlation. (ii) ",
         ("Heteroscedasticity. ", "i"),
         "Echo amplitude, and hence tracking jitter, changes with depth, attenuation and subcutaneous thickness; "
         "skin–capsule distance and subcutaneous fat affected probe agreement and M-probe failure in "
         "[@durango2013]. (iii) ",
         ("Decorrelation. ", "i"),
         "The shear-wave pulse itself decorrelates as it propagates. In TE, geometric spreading is a major cause of this "
         "change in pulse shape, which degrades arrival times obtained by cross-correlation with a fixed reference trace "
         "[@klein2012]. (iv) ",
         ("Outliers. ", "i"),
         "Physiological motion, spatial inhomogeneity and corrupted frames produce gross errors; this is the "
         "motivation for robust TOF fitting [@wang2010,@rouze2010].")
    para("Deng et al. listed eight system-dependent sources of error in shear-wave speed (SWS) measurement "
         "[@deng2016]. They separated those that add variance (arrival-time estimation noise, speckle bias, hardware "
         "fluctuations, phase aberration) from those that add bias. The bias sources were pulse repetition frequency, "
         "beamforming errors and sound-speed mismatch in the coupling medium. Alvarenga et al. built a formal uncertainty budget for ARFI-based "
         "SWS on a research system in phantoms, including the displacement estimator, speckle and temperature. They "
         "reported an expanded uncertainty of 8% [@alvarenga2026]. We found no equivalent published budget for VCTE. "
         "The distinction matters for Section 6: averaging over a region or over repeated acquisitions reduces "
         "variance but not bias [@deng2016].")

    # ============================================================== 4. Estimators
    head("4. Speed estimators: a taxonomy", 1)
    para("Fig. 2 organises the estimators by the information they extract from the map, and Fig. 3 places the "
         "cited methods on a timeline. Table 1 summarises principles, assumptions, robustness and whether a "
         "per-acquisition uncertainty is available. Two features cut across the families. The first is whether the method "
         "reduces the map to a small set of features (arrival times, phases) before fitting, or uses the whole map. "
         "The second is whether it rests on an explicit statistical model of the noise, which is what makes a "
         "model-based interval possible.")
    ms.figure(os.path.join(FIG, "fig2_taxonomy.png"), [
        "Taxonomy of shear-wave speed estimators for a depth–time map. Families are ordered from feature-based "
        "(arrival times or phases) to whole-map, model-based approaches; machine-learning methods may be trained "
        "on either representation. Examples in each box are discussed in Section 4."], 16.0)
    ms.figure(os.path.join(FIG, "fig4_timeline.png"), [
        "Timeline of method development, using publication years of the works cited in this review (one point per "
        "cited work or group of works). Lanes: VCTE and 1-D TE; transferable SWEI/ARFI estimators; inverse and "
        "variational formulations; machine learning; quality, uncertainty and standardisation."], 16.0)

    head("4.1 Time-of-flight estimators", 2)
    para("TOF methods estimate an arrival time at each depth, or a delay between depths. They then fit a straight "
         "line to arrival time versus depth, and the speed is the reciprocal of the slope:")
    ms.equation(M.cat(M.sub(M.r("t"), M.t("a")), M.paren(M.r("z")), M.t(" = "), M.sub(M.r("t"), M.t("0")),
                      M.t(" + "), M.frac(M.r("z"), M.r("c")), M.t(" + "), M.r("ε"), M.paren(M.r("z")),
                      M.t(",      "), M.acc(M.r("c")), M.t(" = 1 / "), M.acc(M.r("b")),
                      M.t(" , ")))
    para("where b is the fitted slope. The ingredients are an arrival-time definition, a line-fitting method and "
         "a set of rules for rejecting points.")
    para(("Arrival-time definitions. ", "b"),
         "The simplest choice is the time of peak displacement at each depth. Palmeri et al. used time-to-peak "
         "displacement outside the region of excitation to estimate liver SWS and reported that it remained usable "
         "when the displacement SNR was poor [@palmeri2008]. Alternatives are the peak of particle velocity, "
         "zero-crossings, the leading edge and cross-correlation with a reference trace. In finite-element simulations "
         "with reflections, estimators that identify the leading edge of the wave performed better, and the kernel "
         "size traded accuracy against resolution [@rouze2012]. In three-dimensional Kelvin–Voigt simulations "
         "[@wiseman2020], time-to-peak on displacements was accurate without noise. Cross-correlation of displacements "
         "was more robust once noise and viscosity were added, whereas methods applied to particle velocity were more "
         "sensitive to both. For TE specifically, Klein et al. showed that cross-correlation with a fixed reference "
         "trace suffers from pulse spreading and improved arrival-time identification by letting the reference spread "
         "[@klein2012]. One refinement searches for the maximum in space and time jointly; another restricts the fit to "
         "samples above an amplitude threshold. In phantoms and in 14 healthy subjects, these improved precision and "
         "success rate over conventional time-to-peak [@amador2017].")
    para(("Robust line fitting. ", "b"),
         "Ordinary least squares on arrival times is sensitive to a few gross outliers. Wang et al. introduced "
         "random sample consensus (RANSAC) [@fischler1981] for TOF SWS estimation. In 123 patient livers, shear-wave "
         "propagation could not be measured in 19, and in the remainder the inlier fraction ranged from 42% to 99%. "
         "RANSAC improved fibrosis staging compared with least squares without outlier removal [@wang2010]. Rouze et "
         "al. replaced the two-step pick-then-fit procedure with a search over straight trajectories, scoring each by "
         "the sum of displacements along it, as in a Radon projection. Radon-sum and RANSAC estimates agreed closely "
         "(correlation above 0.99 in phantoms and 0.91 in vivo) [@rouze2010]. Using all pairwise delays as an "
         "overdetermined linear system, with or without regularisation, is a further generalisation for imaging "
         "[@hollender2015]. Measurement geometry itself can bias TOF estimates: radiation-force TOF measurements "
         "depended on transducer, depth and lateral tracking range [@zhao2011].")
    para(("Window selection. ", "b"),
         "Every TOF estimate depends on the depth and time window. A longer depth window increases the lever arm of "
         "the regression and reduces variance. However, it includes more of the near field at the top and more "
         "attenuated, noisier signal at the bottom. In heterogeneous media it also averages over a larger volume. The analogous "
         "trade-off between accuracy and resolution through kernel size has been shown for two-dimensional SWS "
         "images [@rouze2012]. The time window must contain the pulse at all depths without including late "
         "reflections. In VCTE the depth window is usually fixed by the device, so the estimator, not the operator, "
         "has to cope with acquisitions in which part of the window is uninformative.")
    para(("Fourier-domain shift matching. ", "b"),
         "Rosen and Jiang proposed Fourier-domain shift matching (FDSM), which aligns a series of shear waveforms in "
         "the Fourier domain. The solution space is given by the characteristic curves of the 1-D wave equation. At high "
         "signal quality FDSM agreed closely with the Radon-sum method and with a two-dimensional Fourier-transform "
         "method. When signal quality was reduced, the two-dimensional Fourier-transform results diverged, whereas "
         "agreement between FDSM and the Radon sum was largely maintained [@rosen2018].")
    para(("What TOF does and does not provide. ", "b"),
         "TOF methods are simple, fast and interpretable, and their failure modes are visible on the map. Their "
         "weaknesses follow from the feature-extraction step. Arrival times depend on how the pulse shape changes "
         "with depth (viscosity, diffraction), and a regression-based standard error assumes independent residuals, "
         "which correlated tracking noise violates (Section 6). Trajectory-sum and RANSAC estimators are robust point "
         "estimators, but they do not come with a sampling model. The inlier fraction or the sharpness of the score "
         "peak can serve as quality indices, but neither is a calibrated interval.")

    head("4.2 Phase-velocity and dispersion methods", 2)
    para("Phase methods take the temporal Fourier transform of the trace at each depth and estimate the speed at "
         "frequency f from the spatial gradient of the phase:")
    ms.equation(M.cat(M.r("φ"), M.paren(M.cat(M.r("z"), M.t(","), M.r("f"))), M.t(" = "),
                      M.sub(M.r("φ"), M.t("0")), M.t(" − "),
                      M.frac(M.cat(M.t("2π"), M.r("f"), M.r("z")), M.cat(M.r("c"), M.paren(M.r("f")))),
                      M.t(",      "), M.r("c"), M.paren(M.r("f")), M.t(" = − "),
                      M.frac(M.cat(M.t("2π"), M.r("f")), M.cat(M.r("∂"), M.r("φ"), M.t("/"), M.r("∂"), M.r("z"))),
                      M.t(" .")))
    para("Chen et al. measured the phase shift over the propagation distance at several frequencies and fitted the "
         "resulting dispersion to a viscoelastic model to recover elasticity and viscosity [@chen2004,@chen2009]. "
         "Shear-wave spectroscopy applied a phase-difference algorithm to plane shear waves generated by supersonic "
         "imaging and recovered dispersion curves from 75 to 600 Hz in vivo [@deffieux2009]. The authors noted that "
         "limiting diffraction allows rheology to be separated from geometric effects. Two-dimensional Fourier (k–f) "
         "analysis of the space–time signal gives dispersion curves for guided modes [@bernal2011]. Local phase "
         "velocity imaging estimates speed in the frequency domain at a single frequency or band [@kijanka2019]. "
         "Attenuation can be estimated alongside phase velocity. Because records are short and baselines drift, "
         "one recent proposal avoids Fourier transforms altogether and works on time-domain energy after correcting "
         "baseline drift [@asemani2026].")
    para("Phase methods are attractive in VCTE because the excitation is narrow-band around a known centre "
         "frequency. Their result is also a speed at a stated frequency, which is easier to compare across systems. "
         "Their weak points are the short record (one or two cycles), so frequency resolution is limited; the need "
         "for phase unwrapping; and sensitivity to non-plane geometry. Measured phase velocity and attenuation are "
         "biased by diffraction and reflections when the wave is not plane [@catheline1999a]. In the radiation-force "
         "setting, diffraction corrections are needed to estimate attenuation from non-plane sources [@budelli2017].")

    head("4.3 Model fitting and maximum likelihood", 2)
    para("Instead of extracting features, a model-fitting estimator predicts the entire depth–time map for a "
         "candidate speed and compares it with the data. Catheline et al. showed that a plane-wave Helmholtz "
         "inversion recovers elasticity and viscosity in the ideal plane-wave case but fails for non-plane waves "
         "[@catheline2004]. They also showed that quantitative viscosity mapping requires an inverse problem that "
         "accounts fully for diffraction. The most complete VCTE-specific estimator in this family is that of Audière et al. "
         "[@audiere2014]. Working on the FibroScan shear-wave propagation map, they derived the maximum-likelihood "
         "estimate of speed by comparing the observed displacements with Green’s-function predictions. A simple "
         "parametric model linked the theoretical waveforms to the noisy measurements, including depth-varying "
         "attenuation and time delay. They evaluated the method in finite-element simulations and physical phantoms "
         "and reported very high agreement when the direction of propagation coincided with the beam axis "
         "[@audiere2014].")
    para("Likelihood-based estimators have two advantages. They use every sample in the window, weighted by the "
         "model, so they degrade gracefully when individual arrival times are ambiguous. In principle they also come "
         "with an uncertainty from the curvature of the likelihood, provided that the noise model, including its "
         "correlation, is right. Their weakness is model misspecification. If the forward model (Green’s function, "
         "attenuation law, coupling) or the noise covariance is wrong, the estimate can be biased and the "
         "likelihood-based interval too narrow. Fitting group speeds or dispersion parameters to a material model is "
         "a related strategy [@rouze2018].")

    head("4.4 Inverse-problem, variational and weak-form approaches", 2)
    para("A third line of work treats speed recovery as an inverse problem for the governing partial differential "
         "equation (PDE). For TE, this has included interior elastodynamic inverse problems [@ji2003], recovery of "
         "speed from propagating fronts and from arrival times by level-set inversion [@mclaughlin2006a,@mclaughlin2006b], "
         "and finite-element formulations of shear-modulus reconstruction [@park2009]. A broad survey of model-based "
         "elastography identified ill-posedness and forward-model accuracy as the central difficulties [@doyley2012].")
    para("Algebraic (direct) inversion substitutes the measured field into the PDE and solves for the modulus locally. "
         "In magnetic resonance elastography (MRE), algebraic inversion required adequate SNR not only in the displacement "
         "field but also in its spatial second derivatives [@oliphant2001]. In that analysis, attenuation estimates were "
         "more sensitive to noise than speed estimates. In algebraic Helmholtz inversion, the spatial sampling needed per shear wavelength "
         "depended on the noise level [@papazoglou2008]. Variational and finite-element formulations reduce "
         "the derivative order applied to the data. One example is adjoint-weighted variational equations, which "
         "behaved gracefully in the presence of noise [@barbone2010]. Direct and iterative finite-element inversions are "
         "another; their performance depended strongly on data resolution and excitation frequency [@honarvar2016]. A "
         "third is localised divergence-free finite-element reconstruction, designed for robustness in MRE "
         "[@fovargue2018].")
    para("Weak-form formulations push this idea furthest. Multiplying the wave equation by a smooth test function φ "
         "with compact support and integrating by parts moves every derivative onto φ:")
    ms.equation(M.cat(M.integral2(M.cat(M.r("u"), M.paren(M.cat(M.r("z"), M.t(","), M.r("t"))),
                                        M.paren(M.cat(M.sub(M.r("φ"), M.r("tt")), M.t(" − "),
                                                      M.sup(M.r("c"), M.t("2")), M.sub(M.r("φ"), M.r("zz")))),
                                        M.t(" d"), M.r("z"), M.t(" d"), M.r("t"))), M.t(" = 0 ,")))
    para("so the speed enters a set of linear moment conditions in c² that involve no derivative of the noisy data. "
         "In data-driven identification of PDEs, weak formulations made it possible to recover models from noisy data "
         "where pointwise derivatives fail [@reinbold2020]. Convolutional weak forms evaluated with the fast Fourier "
         "transform gave robust coefficient recovery at high noise [@messenger2021]. For VCTE, a family of test "
         "functions tiled over the depth–time window turns the map into many moment equations. These can be combined "
         "by least squares or, if the noise covariance of the moments is estimated, by generalised-method-of-moments "
         "weighting [@hansen1982]. Because the moments are linear in the data, the covariance of the noise propagates "
         "to them exactly, which offers a route to per-acquisition intervals that account for correlated noise. A "
         "covariance-weighted weak-form estimator of this kind, with per-acquisition intervals, is described "
         "separately by the authors ",
         ("[companion paper, in preparation]", P),
         ". It is mentioned here only as an instance of this family and is not evaluated in this review.")
    para("Inverse and weak-form methods make the model explicit, which is both their strength and their main risk. "
         "They can include viscosity, layering or spreading by changing the operator, but they inherit any "
         "misspecification of that operator (Section 2.3). Validating them on data generated with the same "
         "discretisation they invert, a so-called inverse crime [@kaipio2007], gives over-optimistic results (Section 7).")

    head("4.5 Machine-learning approaches", 2)
    para("Learning-based methods enter at three points. At the tracking stage, convolutional networks estimate "
         "displacement from RF data [@ashikuzzaman2024]. At the speed stage, the first deep-learning "
         "method for 1-D TE treated speed estimation as line detection on the wave-propagation map. Wang et al. "
         "compared five networks and proposed a Transformer-enhanced Hough transform that outputs the slope of the "
         "trajectory directly. On maps from 68 patients, with manual annotation by a single trained rater as the "
         "reference, they reported a coefficient of determination of 0.967 for velocity [@wang2024]. In "
         "radiation-force SWE, networks reconstruct modulus maps from tracked velocity data [@ahmed2021]. Tehrani "
         "et al. noted that networks trained on simulated data may not transfer to real data. They proposed an "
         "unsupervised, physics-inspired loss trained on real noisy data and tested it in phantoms and in the livers of "
         "two subjects [@tehrani2025]. Physics-informed neural networks encode the governing equations as loss terms, "
         "both to infer heterogeneous moduli [@yin2024] and to denoise displacement fields while learning the modulus "
         "[@xie2024]. In MRE, neural-network inversions trained on model-based patterns performed as well as or "
         "better than direct inversion in simulation [@murphy2018].")
    para("Two points deserve emphasis. First, a learned estimator is only as good as its training distribution and "
         "its reference labels. Manual trajectory annotation, as in [@wang2024], measures agreement with a human "
         "reader, not accuracy against a known speed. Second, uncertainty is rarely produced. An exception from MRE "
         "is ElastoNet, which provides uncertainty maps through evidential deep learning [@bustin2025]. Whether such "
         "uncertainties are calibrated, in the sense of Section 6, has to be tested, not assumed.")
    ms.table(
        ["Family", "Principle and input", "Main assumptions", "Robustness (cited evidence)",
         "Per-acquisition uncertainty", "Key refs"],
        [
            ["Peak / leading-edge TOF", "Arrival time per depth (peak, zero-crossing, leading edge); line fit of time "
             "vs depth", "Plane 1-D propagation; shape-preserving pulse; independent residuals",
             "Sensitive to noise and viscosity; leading-edge picks better with reflections",
             "Regression SE possible; assumes independence; rarely reported",
             "[@palmeri2008,@rouze2012,@wiseman2020,@amador2017]"],
            ["Cross-correlation TOF", "Delay of each trace relative to a reference; line fit",
             "Pulse shape similar across depths", "More robust than peak picks with noise; decorrelation from "
             "spreading needs adaptive reference", "As above", "[@klein2012,@wiseman2020,@hollender2015]"],
            ["Robust trajectory fit (RANSAC, Radon sum)", "Consensus line fit, or search of straight trajectories "
             "maximising summed displacement", "Straight trajectory in the window", "Robust to gross outliers",
             "None intrinsic; inlier fraction or score sharpness as quality index", "[@wang2010,@rouze2010]"],
            ["Fourier-domain shift matching", "Align waveforms in the Fourier domain along characteristics of the 1-D "
             "wave equation", "Local plane wave", "Agreement with Radon sum maintained at reduced signal quality",
             "Not reported", "[@rosen2018]"],
            ["Phase velocity / dispersion", "Phase gradient vs depth at f; 2-D FFT; multi-frequency fit to a "
             "rheological model", "Plane wave; adequate bandwidth; phase unwrapping", "Biased by diffraction and "
             "reflections; short records limit frequency resolution", "Regression SE possible; rarely reported",
             "[@chen2004,@deffieux2009,@bernal2011,@kijanka2019]"],
            ["Model fitting / maximum likelihood", "Whole map compared with Green’s-function predictions",
             "Forward model and noise model correct; propagation along beam axis",
             "Uses all samples; sensitive to model misspecification",
             "Possible in principle (likelihood curvature); not routinely reported", "[@catheline2004,@audiere2014]"],
            ["Inverse / variational / weak form", "PDE residual (algebraic), finite-element, adjoint-weighted, "
             "arrival-time inversion, or weak-form moments", "PDE operator correct; boundary/source handled",
             "Algebraic inversion noise-sensitive; weak forms avoid data derivatives",
             "Possible via propagated noise covariance; depends on formulation",
             "[@ji2003,@oliphant2001,@barbone2010,@messenger2021]"],
            ["Machine learning", "Network maps the map (or RF data) to speed; may include physics losses",
             "Training data representative of test data", "Reported good agreement with references; "
             "transfer from simulation to real data is an open issue", "Rare; evidential uncertainty in MRE",
             "[@wang2024,@tehrani2025,@yin2024,@bustin2025]"],
        ],
        "Families of shear-wave speed estimators applicable to a VCTE depth–time map.",
        col_widths_cm=[2.4, 3.3, 2.7, 3.1, 2.6, 1.9], font_pt=8,
        notes=["SE, standard error; TOF, time-of-flight; MRE, magnetic resonance elastography. The term ‘rarely "
               "reported’ refers to the cited publications and to commercial outputs. It is not a statement about what "
               "the method could provide."])
    keep_table_together(ms)

    head("4.6 How the families see the same map: a simulated illustration", 2)
    para("Fig. 4 applies one representative of each family to the same simulated VCTE-like map. The map contains a "
         "plane elastic wave at 2 m/s from a one-cycle 50 Hz source, plus additive noise that is correlated in depth "
         "and time and grows with depth. Fig. 4A shows per-depth arrival times. Peak picks jump between neighbouring extrema where the noise "
         "distorts the pulse, whereas cross-correlation delays are smoother. Both regression lines lie close to the "
         "true slope. Fig. 4B shows the unwrapped phase of the 50 Hz Fourier component, whose slope gives the phase "
         "velocity. The correlated noise produces slow undulations around the straight line rather than "
         "independent scatter. Fig. 4C shows the trajectory-sum score as a function of trial speed. The maximum lies "
         "near the true value, but the peak is broad and asymmetric, because a straight-line score is flat along "
         "directions in which the band is wide. Fig. 4D repeats the experiment over 150 noise realisations. In this "
         "configuration, the median of every estimator was close to 2 m/s (1.98–2.04 m/s). The IQR, however, differed "
         "threefold, from about 0.07 m/s (cross-correlation) to about 0.22–0.24 m/s (peak picking and trajectory "
         "sum). Occasional phase-unwrapping failures produced extreme values.")
    ms.figure(os.path.join(FIG, "fig3_tutorial.png"), [
        "How estimator families see the same map (simulated illustration). (A) Arrival time versus depth from "
        "per-depth peak picking and from cross-correlation with the trace at the ROI centre, with least-squares "
        "lines; dotted, true slope 1/c. (B) Unwrapped phase of the 50 Hz Fourier component versus depth, with the "
        "fitted slope. (C) Normalised trajectory (Radon) sum versus trial speed (log axis); dotted, true speed. "
        "(D) Estimates from 150 independent noise realisations (points), with median (horizontal bar) and IQR "
        "(vertical bar); estimates are restricted to 0.5–6 m/s by the search range. Settings as in Fig. 1 except "
        "SNR 12 dB. These are illustrations of behaviour under one set of assumptions, not a benchmark."], 16.0)
    para("The illustration is deliberately simple: one speed, no viscosity, no diffraction and a single noise "
         "model. It is not a ranking of methods. Rankings change with SNR, noise correlation, viscosity and window, "
         "as the parametric studies cited above show [@wiseman2020,@rouze2012]. Its purpose is to show that "
         "estimators which agree on average can differ substantially in spread. It also shows that each family "
         "reduces the map to a different intermediate object (points, a phase curve, a score function), and each "
         "object has its own failure mode.")

    # ============================================================== 5. Quality criteria
    head("5. Quality criteria and reliability in clinical practice", 1)
    para("Because a single VCTE acquisition can fail silently, clinical practice relies on repetition and on rules "
         "applied to the set of acquisitions. The now-standard rules require at least ten valid "
         "measurements, a success rate (valid over total acquisitions) of at least 60% and an IQR/median ratio "
         "(IQR/M) of 0.30 or less [@castera2010,@boursier2013]. Table 2 summarises studies that tested these rules "
         "against outcomes.")
    para("The evidence is mixed. In a five-year series of 13,369 examinations, failure (no valid shot) occurred in "
         "3.1% and unreliable results under the three-part rule in a further 15.8% [@castera2010]. These were mainly "
         "associated with BMI above 30 kg/m² and limited operator experience [@castera2010]. Lucidarme et al. found IQR/M, but not the success "
         "rate, to be associated with discordance between TE and histology, with 0.21 as the most discriminant cut-off "
         "[@lucidarme2009]. In 1,165 patients with biopsy, examinations meeting the usual reliability rule "
         "did not reach significantly higher accuracy than those failing it. Both the median stiffness and IQR/M were "
         "independently associated with fibrosis stage, whereas neither the number of valid measurements nor the success rate had a significant "
         "influence [@boursier2013]. Boursier et al. proposed three categories that depend on both IQR/M and the median "
         "(Table 2). Schwabl et al. found that these criteria increased the proportion of accurate examinations "
         "without reducing diagnostic performance for cirrhosis and portal hypertension [@schwabl2015]. In a "
         "multicentre NAFLD cohort examined with newer hardware and automatic probe selection, failure was 3.2% and "
         "unreliability 3.9%, but 18% of back-to-back LSM pairs showed significant disagreement [@vuppalanchi2018]. "
         "Reproducibility between observers was high overall but lower with higher BMI, steatosis and lower fibrosis "
         "stage [@fraquelli2007].")
    ms.table(
        ["Study", "Setting", "Criterion examined", "Main finding (as reported in the abstract)"],
        [
            ["Castéra et al. 2010 [@castera2010]", "13,369 examinations, 5 years",
             "Unreliable: <10 valid shots, IQR/LSM >30% or success rate <60%",
             "Failure 3.1%, unreliable 15.8%; associated with BMI >30 kg/m² and operator experience <500 examinations"],
            ["Lucidarme et al. 2009 [@lucidarme2009]", "254 patients, HCV, biopsy", "IQR/M; success rate",
             "IQR/M associated with discordance (best cut-off 0.21); success rate not associated with accuracy"],
            ["Myers et al. 2012 [@myers2012]", "276 patients, BMI ≥28 kg/m², M vs XL probe", "Same three-part rule",
             "Reliable 73% (XL) vs 50% (M); failure 1.1% vs 16%"],
            ["Boursier et al. 2013 [@boursier2013]", "1,165 patients, biopsy, 19 centres",
             "Usual rule vs IQR/M by median", "Usual rule: 85.8% vs 81.5% well classified for cirrhosis (P = 0.082). "
             "New: very reliable IQR/M ≤0.10; reliable 0.10–0.30, or >0.30 with median <7.1 kPa; poorly reliable >0.30 "
             "with median ≥7.1 kPa (90.4%, 85.8%, 69.5% well classified)"],
            ["Schwabl et al. 2015 [@schwabl2015]", "226 patients, biopsy and HVPG", "Traditional vs new criteria",
             "Accurate 83.2% (new) vs reliable 71.6% (traditional); diagnostic performance maintained"],
            ["Fraquelli et al. 2007 [@fraquelli2007]", "200 patients, two operators", "Intra- and inter-observer ICC",
             "ICC 0.98; lower with BMI >25 kg/m², steatosis and F <2"],
            ["Vuppalanchi et al. 2018 [@vuppalanchi2018]", "992 NAFLD patients, M+/XL+", "Unreliable: IQR/M >30%",
             "Failure 3.2%, unreliable 3.9%; significant back-to-back disagreement in 18% of LSM pairs"],
        ],
        "Reliability and quality criteria for VCTE liver stiffness evaluated against clinical outcomes.",
        col_widths_cm=[3.2, 3.2, 3.8, 5.8], font_pt=8.5,
        notes=["HCV, hepatitis C virus; HVPG, hepatic venous pressure gradient; ICC, intraclass correlation "
               "coefficient; IQR/M, interquartile range divided by median; LSM, liver stiffness measurement."])
    keep_table_together(ms)
    para("From the estimator’s perspective, three points stand out. First, IQR/M is a measure of between-acquisition "
         "dispersion. It combines estimator noise, tracking noise, probe repositioning, respiration and real spatial "
         "heterogeneity, and cannot separate them. Second, the ‘valid measurement’ step is itself a hidden classifier "
         "inside the device, and its rules are not published in detail. The success rate therefore mixes estimator "
         "behaviour with operator behaviour. Third, the dependence of acceptable IQR/M on the median in "
         "[@boursier2013] is what one would expect if speed errors were roughly proportional to speed and stiffness "
         "scales with c². Relative dispersion in kilopascals then carries different clinical weight at different "
         "stiffness levels. A per-acquisition, model-based uncertainty would complement, not replace, these rules. It "
         "would also help with biological confounders that raise stiffness without fibrosis, such as cholestasis, "
         "venous congestion and acute hepatitis [@millonig2008,@millonig2010,@arena2008,@mueller2010]. These confounders produce consistent, precisely measured but misleading values, which no "
         "dispersion-based quality criterion can detect.")
    para("Across technologies, a meta-analysis comparing radiation-force elastography with TE found unreliable "
         "measurements in 6.6% of TE examinations versus 2.1% with ARFI, with similar diagnostic accuracy "
         "[@bota2013]. In a direct comparison in NAFLD, MRE had higher intra- and inter-observer reproducibility than "
         "VCTE and two-dimensional SWE [@imajo2022]. Society guidelines describe the acquisition protocol and quality "
         "indicators for each technology [@ferraioli2018,@dietrich2017,@barr2020].")

    # ============================================================== 6. Uncertainty quantification
    head("6. Uncertainty quantification", 1)
    head("6.1 What is reported today", 2)
    para("A VCTE examination reports a median stiffness, an IQR and a success rate. The IQR is an empirical spread "
         "over repeated acquisitions within one examination, so it is a repeatability indicator, not a confidence "
         "interval for the patient’s stiffness. The metrology literature on quantitative imaging biomarkers "
         "distinguishes bias, repeatability and reproducibility, and recommends study designs and statistics for each "
         "[@kessler2015,@raunig2015,@sullivan2015,@obuchowski2015]. In those terms, the IQR addresses within-session "
         "repeatability only, and says nothing about bias relative to a reference [@deng2016,@palmeri2021].")
    head("6.2 Resampling and repeat-measurement approaches", 2)
    para("Repeat-measurement intervals are the most direct route. The spread of repeated acquisitions can be "
         "converted into an interval for the median, either by order statistics or by the bootstrap [@efron1979]. "
         "Such intervals capture whatever varies between acquisitions, including repositioning and respiration, which "
         "is an advantage. Their limits follow from the same fact. With about ten acquisitions, intervals for a median "
         "are wide and discrete. The acquisitions are not independent if the probe barely moves, and the interval says "
         "nothing about a single acquisition, which is what a real-time quality indicator needs. Agreement between "
         "repeated examinations or devices should be analysed with limits of agreement rather than correlation "
         "[@bland1986]. Within one acquisition, resampling depths or time windows is possible, but correlated noise "
         "means that naive resampling of individual samples underestimates variance. Resampling must respect the "
         "correlation structure, for example by using blocks.")
    head("6.3 Model-based intervals", 2)
    para("Estimators that rest on an explicit statistical model can report an interval for each acquisition. "
         "Regression-based TOF and phase estimators provide a standard error for the slope. Likelihood-based "
         "estimators provide the curvature of the likelihood [@audiere2014]. Weak-form and moment estimators provide "
         "a sandwich covariance once the covariance of the moment conditions is estimated [@hansen1982]. Learned "
         "estimators can be trained to output a distribution [@bustin2025]. In each case, the interval is only as "
         "good as the noise model behind it. Fig. 5 illustrates the commonest failure. Ordinary-least-squares "
         "intervals for peak-TOF and phase-gradient estimators reach their nominal 95% coverage when the noise is "
         "white. When the noise is correlated and depth-dependent, as tracking noise is (Section 3), they cover the "
         "true speed in only about 64% and 53% of realisations. The point estimate is not biased in this simulation; the "
         "variance is underestimated because neighbouring residuals are not independent.")
    ms.figure(os.path.join(FIG, "fig5_uncertainty.png"), [
        "Examination-level spread versus per-acquisition uncertainty (simulated illustration). (A) Ten simulated "
        "acquisitions of the same medium (c = 1.6 m/s, E = 3ρc² with ρ = 1000 kg/m³, SNR 10 dB, correlated "
        "depth-dependent noise). Points show peak-TOF estimates with their naive 95% regression intervals (bars), "
        "together with the median (line) and the IQR (band). The IQR/M summarises the spread of the estimates; the bars show that "
        "precision differs between acquisitions, information that the median and IQR discard. (B) Empirical "
        "coverage of nominal 95% ordinary-least-squares intervals for peak-TOF and 50 Hz phase-gradient estimators, "
        "with white versus correlated, depth-dependent noise. Each bar summarises 300 realisations (c = 2 m/s, "
        "SNR 15 dB)."],
        16.0)
    para("Per-acquisition intervals would also change how acquisitions are combined. If each acquisition i "
         "reports an estimate with variance σ", ("i", "sub"), ("2", "sup"),
         ", the acquisitions can be pooled by inverse-variance weighting instead of an unweighted median, so that "
         "precise acquisitions count for more. Comparing the observed spread between acquisitions with the spread "
         "predicted from the σ", ("i", "sub"),
         " gives a direct test of heterogeneity. Excess spread indicates variation that the estimator’s model does "
         "not contain, such as repositioning, respiration, regional differences or an unmodelled bias. The "
         "examination-level summary would then separate two quantities that the IQR/M currently merges: "
         "within-acquisition measurement uncertainty and between-acquisition variability. Both are clinically "
         "informative, but they call for different actions (repeat the acquisition versus move the probe or question "
         "the physiology). Whatever the combination rule, speed intervals must be transformed to stiffness through "
         "E = 3ρc². The transformation is monotone, so interval end points transform directly, but the interval "
         "becomes asymmetric and roughly twice as wide in relative terms.")
    head("6.4 Calibration and coverage", 2)
    para("An uncertainty is useful only if it is calibrated. Nominal 95% intervals should contain the true value in "
         "about 95% of cases, across the conditions in which the device is used, and not only on average. Calibration "
         "can be checked directly in simulation and in phantoms with a known reference. In vivo it can be checked "
         "indirectly, by comparing the predicted variance of the difference between repeated acquisitions with the observed "
         "variance. Scoring rules that reward both sharpness and calibration offer a principled way to compare "
         "probabilistic outputs [@gneiting2007]. We found no published study that reports the empirical coverage of "
         "per-acquisition intervals for a VCTE estimator, either in phantoms or in repeat-measurement data. Closing "
         "this gap is perhaps the single most useful methodological step for the field (Section 8). Coverage should "
         "be reported separately by noise level, depth, stiffness range and probe. A method can be calibrated "
         "on average while under-covering in difficult subgroups, and those are the ones that matter clinically.")
    para("Finally, uncertainty in speed is not uncertainty in fibrosis stage. Because of biological confounders "
         "(Section 5) and biopsy sampling error [@regev2002], even a perfectly calibrated speed interval would not map "
         "onto stage directly. A separate clinical model would be needed to turn it into a probability of a "
         "histological stage. That distinction should be kept explicit in reporting.")

    # ============================================================== 7. Validation
    head("7. Validation practices", 1)
    para("Validation of an estimator has to answer three different questions. Is it accurate where the truth is "
         "known? Is it precise where measurements can be repeated, and is it useful where a clinical reference exists? "
         "Table 3 lists the main approaches. The QIBA framework separates these questions explicitly and proposes "
         "designs with a known true value (phantoms, digital reference objects), with a reference standard, and "
         "without one [@obuchowski2015,@raunig2015]. The QIBA ultrasound effort adopted shear-wave speed as the "
         "biomarker for liver fibrosis staging [@hall2013].")
    para(("Simulation. ", "b"),
         "Simulation gives exact ground truth and full control of noise, viscosity, geometry and coupling. "
         "Finite-element models of the tissue response to radiation force, validated in phantoms [@palmeri2005], "
         "Green’s-function models [@wiseman2020,@audiere2014] and finite-element models of TE [@zhao2017] have all "
         "been used. The main risk is the inverse crime: testing an estimator on data generated with the same model "
         "and discretisation it inverts [@kaipio2007]. Forward data should come from an independent solver, or at "
         "least from a finer grid with different numerics. They should also include effects the estimator does not "
         "model (viscosity, spreading, layers, correlated noise, outliers), so that robustness to misspecification "
         "is tested. Simulated maps must also pass through a realistic tracking stage, because the noise that matters "
         "is the noise after displacement estimation (Section 3).")
    para(("Phantoms. ", "b"),
         "Elastic phantoms provide stable, traceable references. Copolymer-in-oil materials were shown to "
         "be stable over time with tissue-like mechanical and acoustic properties [@oudry2009a]. In 19 phantoms, "
         "FibroScan and MRE measurements were highly correlated with no evidence of systematic difference "
         "[@oudry2009b]. Elastic phantoms cannot reveal dispersion-related bias, however. In QIBA studies, "
         "between-system SWS differences were larger in viscoelastic phantoms than in elastic ones [@palmeri2021]. In "
         "the same work, an MRE system matched the ultrasound systems best at 140 Hz but was biased at the clinical "
         "60 Hz. A "
         "six-system study found that speed rose with shear-wave frequency across modalities, with TE lowest "
         "[@kishimoto2022]. A liquid polyacrylamide phantom was designed to mimic the dispersion of liver stiffness "
         "and to characterise the frequency bandwidth of clinical devices, including FibroScan [@morr2022]. Good "
         "agreement within one platform should not be mistaken for agreement between platforms.")
    para(("In vivo reference standards. ", "b"),
         "Histology remains the clinical reference [@friedrich2008,@eddowes2019], but it is an imperfect one: "
         "when one biopsy was taken from each liver lobe, the two specimens frequently disagreed [@regev2002]. An estimator that is more "
         "precise will not necessarily show a higher area under the receiver operating characteristic curve against "
         "a noisy reference. Method papers therefore need technical end points (bias in phantoms, repeatability in "
         "vivo, coverage) in addition to diagnostic ones. MRE offers a cross-modality comparison [@yin2007,@imajo2022], "
         "with the caveat that it operates at a different frequency [@palmeri2021].")
    para(("Inter-system bias. ", "b"),
         "Systematic differences between devices are well documented: between commercial SWE systems in phantoms "
         "[@palmeri2021,@kishimoto2022], between XL and M probes in patients [@durango2013], and between 1-D TE "
         "devices from different manufacturers [@xu2019,@serra2020]. The SRU update notes that QIBA efforts have "
         "reduced between-system variability in radiation-force systems [@barr2020]. For VCTE, publishing the "
         "estimator and its validation data would allow such bias to be traced to the acquisition, the tracking or "
         "the estimator. The bias would then no longer be absorbed into device-specific cut-offs.")
    ms.table(
        ["Approach", "What it establishes", "Main limitation", "Examples"],
        [
            ["Analytic / numerical simulation", "Accuracy with known truth; behaviour under controlled noise, "
             "viscosity, geometry", "Inverse crime if forward and inverse models coincide; realism of tracking noise",
             "[@palmeri2005,@wiseman2020,@audiere2014,@kaipio2007]"],
            ["Elastic phantoms", "Bias against a traceable reference; repeatability", "No dispersion; idealised "
             "coupling and geometry", "[@oudry2009a,@oudry2009b]"],
            ["Viscoelastic phantoms", "Frequency-dependent bias between systems", "Material model and stability; "
             "limited heterogeneity", "[@palmeri2021,@kishimoto2022,@morr2022]"],
            ["Cross-modality comparison", "Consistency with MRE", "Different frequency and volume sampled",
             "[@oudry2009b,@yin2007,@imajo2022]"],
            ["In vivo repeatability", "Within- and between-operator precision", "Truth unknown; mixes "
             "physiological and technical variation", "[@fraquelli2007,@vuppalanchi2018,@imajo2022]"],
            ["Histological reference", "Diagnostic relevance", "Sampling error and spectrum effects; confounders",
             "[@friedrich2008,@eddowes2019,@regev2002]"],
            ["Metrology framework (QIBA)", "Defined terms, designs and statistics for bias, repeatability, "
             "reproducibility", "Requires coordinated multi-site effort",
             "[@raunig2015,@obuchowski2015,@sullivan2015,@hall2013]"],
        ],
        "Validation approaches and reference standards for shear-wave speed estimators.",
        col_widths_cm=[3.2, 4.4, 4.6, 3.8], font_pt=8.5,
        notes=["MRE, magnetic resonance elastography; QIBA, Quantitative Imaging Biomarkers Alliance."])
    keep_table_together(ms)

    # ============================================================== 8. Open challenges
    head("8. Open challenges and future directions", 1)
    para("Table 4 pairs the main open problems with concrete research steps. Four deserve comment.")
    para(("Calibrated per-acquisition uncertainty. ", "b"),
         "The combination of correlated, depth-dependent tracking noise (Section 3) and feature-based estimators "
         "explains why naive intervals under-cover (Fig. 5). Estimators whose statistics follow from an explicit "
         "noise model can in principle report honest intervals. Examples are likelihood, moment or weak-form "
         "estimators with estimated noise covariance, and learned estimators trained to be calibrated. Demonstrating coverage in "
         "simulation, in phantoms and in repeat-acquisition data, stratified by difficulty, should become a standard "
         "end point.")
    para(("Viscosity-aware estimation and a stated frequency. ", "b"),
         "Group speed depends on the pulse spectrum and on the estimator [@wiseman2020,@rouze2018]. A VCTE "
         "speed should therefore ideally be reported at a stated frequency, or together with a dispersion parameter. "
         "This is now common in the radiation-force literature [@nightingale2015,@deffieux2009]. Viscoelastic phantoms with known "
         "dispersion [@morr2022] make this testable.")
    para(("Shared benchmarks. ", "b"),
         "Methods papers in this area are rarely comparable, because each uses its own simulations and phantoms. A "
         "public set of VCTE-like depth–time maps would allow direct comparison. It should include simulations from "
         "independent solvers, phantom acquisitions with reference speeds and repeated in vivo acquisitions, all with "
         "the tracking stage included. Machine-learning methods in particular need held-out real data to show that "
         "they transfer [@tehrani2025].")
    para(("Transparency and reporting. ", "b"),
         "Commercial estimators, including the rule that marks an acquisition as valid, are not described in enough "
         "detail to reproduce. Reporting the estimator, its window, its rejection rules and its validation against "
         "the QIBA metrology terms [@kessler2015,@raunig2015] would make inter-device differences interpretable and "
         "would allow independent groups to propose improvements.")
    ms.table(
        ["Open problem", "Why it matters", "Suggested research"],
        [
            ["No calibrated per-acquisition interval", "IQR/M mixes sources; cannot flag a single poor acquisition",
             "Model-based intervals with estimated noise covariance; coverage studies in simulation, phantoms and "
             "repeat acquisitions"],
            ["Correlated, depth-dependent tracking noise", "Invalidates independence-based standard errors",
             "Characterise noise covariance from pre-arrival data; propagate it through estimators"],
            ["Viscosity and dispersion", "Group speed depends on pulse spectrum and estimator",
             "Report speed at a stated frequency or with a dispersion index; test in viscoelastic phantoms"],
            ["Near field, diffraction, beam misalignment", "Model misspecification biases speed",
             "Sensitivity analyses with independent forward solvers; misspecification-robust estimators"],
            ["Inter-system and inter-probe bias", "Device-specific cut-offs; limited portability",
             "Publish estimators; joint phantom studies across 1-D TE devices following QIBA designs"],
            ["Opaque acceptance rules", "Success rate mixes estimator and operator behaviour",
             "Report rejection criteria; relate them to per-acquisition uncertainty"],
            ["Learning-based estimators", "Training/test mismatch; uncalibrated outputs",
             "Train on independent simulations plus real data; report calibration on held-out data"],
            ["No shared benchmark", "Methods are not comparable across papers",
             "Public depth–time map datasets with reference speeds and repeat acquisitions"],
        ],
        "Open problems in VCTE speed estimation and suggested research.",
        col_widths_cm=[4.2, 5.0, 6.8], font_pt=8.5)
    keep_table_together(ms)

    # ============================================================== 9. Conclusions
    head("9. Conclusions", 1)
    para("VCTE turns a short, noisy depth–time map into one number per acquisition and a median per examination. "
         "Between those two steps sits an estimator whose design determines bias, precision and the ability to report "
         "uncertainty. Time-of-flight methods are robust and transparent but reduce the map to arrival times and "
         "provide no trustworthy interval when noise is correlated. Phase methods tie the speed to a frequency but "
         "suffer from short records and diffraction. Likelihood, inverse-problem and weak-form methods use the whole "
         "map and can carry model-based uncertainty, but depend on the correctness of their models. Learning-based "
         "methods are promising but still need evidence that they transfer and are calibrated. Clinical reliability "
         "rules based on the IQR/median capture between-acquisition dispersion and are only partly linked to "
         "diagnostic accuracy. The most useful next steps are calibrated per-acquisition uncertainty, verified by "
         "coverage studies, and reporting of speed at a stated frequency. Shared benchmark data and transparent "
         "description of estimators and acceptance rules are also needed.")

    C.elsevier_declarations(ms, [
        "No new clinical data were generated. The simulated illustrations (Figs. 1, 4 and 5) were produced with "
        "open-source Python code that is available from the corresponding author ",
        ("[repository link to be added]", P), "."])
    return ms


def word_count(path):
    from docx import Document
    d = Document(path)
    txt = []
    started = False
    for p in d.paragraphs:
        s = p.text.strip()
        if s == "1. Introduction":
            started = True
        if s in ("CRediT authorship contribution statement", "References"):
            break
        if started and not s.startswith(("Fig. ", "Table ")):
            txt.append(s)
    return len(" ".join(txt).split())


if __name__ == "__main__":
    C.build_numbered(body, REFS, OUT)
    print("main-text words (Introduction to Conclusions, excl. captions/tables):", word_count(OUT))
    print("abstract words:", len(ABSTRACT.split()))
    if "--pdf" in sys.argv:
        pdf = C.to_pdf(OUT)
        pngs = C.pdf_pages_png(pdf, os.path.join(HERE, "_pages"), dpi=70)
        print("pdf", pdf, "pages", len(pngs))
