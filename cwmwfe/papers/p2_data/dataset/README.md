# Simulated transient-elastography shear-wave propagation maps with ground truth and estimator outputs

1890 noisy depth–time displacement maps (101 depths × 601 times; 20–70 mm in 0.5 mm steps, −10 to 90 ms
at 6 kHz) of a 50 Hz single-period shear-wave pulse, with the true and reference shear-wave speed of every
map and the outputs (speed, 95 % interval, success flag, runtime) of every estimator variant evaluated.

| File | Content |
|---|---|
| `maps_E1_snr.npz` | 750 maps: plane wave, correlated noise N3, SNR 5/10/15/20/30 dB, speeds 1/1.5/2/3/4 m/s, 30 replicates |
| `maps_E2_noise.npz` | 600 maps: plane wave, noise N1/N2/N4/N5 at 15 dB, 5 speeds, 30 replicates |
| `maps_E3_mismatch.npz` | 450 maps: spherical, Kelvin–Voigt and two-layer media, N3 at 15 dB, 5 speeds, 30 replicates |
| `maps_E5_speed5.npz` | 90 maps: plane wave at 5 m/s, N3 at 10/15/20 dB, 30 replicates |
| `clean_fields.npz` | the 21 noise-free fields `u` (model × speed) with `c_true` and `c_ref` |
| `metadata.csv` | one row per map: `map_id` (= seed), experiment, file, index, forward_model, noise_model, snr_db, c_true_m_s, c_ref_m_s, replicate, seed |
| `estimates.csv` | one row per map × estimator: c_hat, ci_lo, ci_hi (95 %), ok, runtime_ms |
| `simulation_parameters.json` | grid, ROI, source, noise-model parameters, viscosity, layer settings, seeds, frozen estimator parameters |
| `SHA256SUMS.txt` | checksums |
| `load_example.py` | minimal loading example (numpy only) |

Each `.npz` holds `U` (n × 101 × 601, float32, baseline median removed per depth), `z_mm`, `t_ms` and `map_id`.
Speeds are in m/s (= mm/ms); displacements are normalised to a unit-amplitude source.
Every map can be regenerated from its seed with the generator code (`extra.regen_map` in the code repository).
The reference speed `c_ref` equals the true speed except for Kelvin–Voigt media (phase velocity at 50 Hz)
and layered media (travel-time-averaged speed over the 25–65 mm ROI).

Licence: [CC BY 4.0 proposed — to be confirmed by the authors]. Citation: [data article and DOI to be added].
