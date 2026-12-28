[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000838-blue)](https://doi.org/10.82901/nemar.nm000838)

# tai chi meditation data_Qi

Functional near-infrared spectroscopy (fNIRS) recordings from 32 long-term tai chi practitioners, converted to BIDS-NIRS (BIDS 1.10, SNIRF) from a public Mendeley Data release. Please cite the original release.

This is a derivative dataset: the release holds oxygenated (HbO) and deoxygenated (HbR) haemoglobin concentration changes, not measured light intensities, and does not say how they were computed. The released values are unchanged.

## Overview

- 32 participants, 32 SNIRF recordings (one per participant), no sessions.
- 48 channels per recording: 24 HbO and 24 HbR (10 sources, 8 detectors, 24 source-detector pairs).
- Sampling rate 10 Hz; 240 s per recording; 2.133 h in total.

## Source

- Record: https://data.mendeley.com/datasets/y7c53h45jw/1
- Dataset DOI: https://doi.org/10.17632/y7c53h45jw.1 (version 1, 2021)
- Creator: Shuo Guan
- Licence stated by the source: CC-BY-4.0. This dataset is distributed under the same licence (see `LICENSE`).
- The whole release was converted: 32 MATLAB files, one per participant. The original files stay at the source and are not included here.
- 24 of the 32 source files are also in another Mendeley Data record by the same depositor, https://doi.org/10.17632/kgrgzn32g9 (identical SHA-256 checksums). Do not count them twice when combining the two.

## Task

The source record says: "Data on hemodynamic parameters of resting and tai chi meditation states in long-term tai Chi practitioners were collected using FNIRS".

It does not say which state, or which sequence of states, each file holds. The source file names all contain "A-C", which the record does not explain. The BIDS task label is therefore `unknown`; it was not guessed. Users who need the condition of a recording should ask the creator.

## Events

The source files hold no stimulus or state markers, so there are no events.tsv files.

## Participants

`participants.tsv` has only `participant_id`. The release gives no age, sex or other information per participant.

## Recording details

| Item | Value | Basis |
|---|---|---|
| Sampling rate | 10 Hz | stated in the source files |
| Wavelengths | 757.5 and 852 nm | stated in the source files |
| Source-detector distance | 3 as stored (read as cm) | value from the source files; unit from the export software |
| Differential path-length factor | 6 | stated in the source files |
| Channel labels | Rx1-Tx1, Rx1-Tx2, ... | stated in the source files |
| Device | Artinis, exported with OxySoft; model not known | inferred from the file structure |
| Haemoglobin unit | uM | inferred from the OxySoft export convention |

The device and the unit are inferences; the release states neither.

## Conversion

- Values were not filtered, resampled, cropped or rescaled. Each SNIRF file was read back and compared with its source file: samples, time vector and channel list were equal.
- HbO and HbR are stored in `/nirs/data1` as processed channels, ordered by source-detector pair.
- Participant labels p001 to p032 replace the letter codes in the source file names.
- The release has no optode positions. `optodes.tsv` lists the optodes with n/a coordinates, and the SNIRF probe stores NaN.

## Data quality

- 184 of the 1,536 channels (12.0 %) are marked `bad` in the `*_channels.tsv` files, with the reason in `status_description`. In 140 of them, more than half of the samples repeat the sample before, so they are flat for most of the recording. In the other 44 (`partial_flat_channel`), 11 to 49 % of the samples do; in the channels marked `good` it is at most 10 %. All channels are kept as released (see Channel QC below).
- Values carry a constant offset per channel that is not physiological. Remove the channel mean before comparing channels.
- Three recordings are outliers in the quality check (`code/qc/recordings.tsv`).

## File organization

- `sub-<label>/nirs/`: recording (`_nirs.snirf`), sidecar (`_nirs.json`), channels, optodes and coordinate system.
- `derivatives/neuralreport/`: automated signal-quality report (`report.html`, `summary.json`).
- `code/`: conversion code, quality checks (`code/qc/`) and a processing example (`code/processing/`).

## Ethics

Approved by the Ethics Committee of Dalian University of Technology (approval number: 2020-006), confirmed in writing by the corresponding author and forwarded to NEMAR Support.

## Channel QC

184 channels across `*_channels.tsv` (65 dead/flat channels across 17 recordings with zero fraction > 0.99 or zero standard deviation, plus 119 partial-flat/saturated ceiling channels across 25 recordings) are marked `status=bad` with `status_description`.
