# Review packet: mendeley_y7c53h45jw

- cid: mendeley:y7c53h45jw | family: table | census format: generic:mat | device: unknown | licence: CC-BY-4.0 | census hours 2.13 | census participants unknown
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/mendeley_y7c53h45jw/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/fc1fc6c232/scripts/fnirs_bids (commit fc1fc6c232)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/fc1fc6c232/scripts/fnirs_bids/configs/mendeley_y7c53h45jw.json

## Gate report
```json
{
 "id": "mendeley_y7c53h45jw",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 962,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 640,
   "warning:JSON_KEY_RECOMMENDED": 289,
   "warning:EVENTS_TSV_MISSING": 32,
   "warning:TOO_FEW_AUTHORS": 1
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 32,
  "ok": 32,
  "data_exact": 32,
  "n_times_ok": 32,
  "time_equal": 32,
  "mne_ok": 32
 },
 "events": {
  "expected": 0,
  "tsv": 0,
  "src_stim_rows": 0,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0
 },
 "warnings": [
  "task label unknown"
 ],
 "privacy": {
  "n_files": 165,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 30
 },
 "files": 165,
 "bytes": 35203800,
 "subjects": 32,
 "hours": 2.133,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format table; formats seen {'table': 32, 'duplicates_by_fingerprint': 0}; selected 32; ok 32; fail 0; subjects 32 (census measured unknown); hours 2.133; subject rules {'auto:folder': 32}
- errors: 0
- first and last recordings (of 32):
  - {"bids": "sub-p001/nirs/sub-p001_task-unknown_nirs.snirf", "n_times_src": 2400, "n_times_out": 2400, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 10.0, "duration_s": 240.0, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector of each channel from the struct channel labels (Rx<d>-Tx<s>: 10 sources, 8 detectors)", "probe wavelengths [757.5, 852.0] nm from the struct field wavelength", "NIRS-KIT-style MATLAB struct (v5); fs from variable fs"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
  - {"bids": "sub-p002/nirs/sub-p002_task-unknown_nirs.snirf", "n_times_src": 2400, "n_times_out": 2400, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 10.0, "duration_s": 240.0, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector of each channel from the struct channel labels (Rx<d>-Tx<s>: 10 sources, 8 detectors)", "probe wavelengths [757.5, 852.0] nm from the struct field wavelength", "NIRS-KIT-style MATLAB struct (v5); fs from variable fs"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
  - {"bids": "sub-p003/nirs/sub-p003_task-unknown_nirs.snirf", "n_times_src": 2400, "n_times_out": 2400, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 10.0, "duration_s": 240.0, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector of each channel from the struct channel labels (Rx<d>-Tx<s>: 10 sources, 8 detectors)", "probe wavelengths [757.5, 852.0] nm from the struct field wavelength", "NIRS-KIT-style MATLAB struct (v5); fs from variable fs"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
  - {"bids": "sub-p031/nirs/sub-p031_task-unknown_nirs.snirf", "n_times_src": 2400, "n_times_out": 2400, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 10.0, "duration_s": 240.0, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector of each channel from the struct channel labels (Rx<d>-Tx<s>: 10 sources, 8 detectors)", "probe wavelengths [757.5, 852.0] nm from the struct field wavelength", "NIRS-KIT-style MATLAB struct (v5); fs from variable fs"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
  - {"bids": "sub-p032/nirs/sub-p032_task-unknown_nirs.snirf", "n_times_src": 2400, "n_times_out": 2400, "n_ch_src": 48, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 10.0, "duration_s": 240.0, "pos_dim": 0, "mne_ok": true, "notes": ["source/detector of each channel from the struct channel labels (Rx<d>-Tx<s>: 10 sources, 8 detectors)", "probe wavelengths [757.5, 852.0] nm from the struct field wavelength", "NIRS-KIT-style MATLAB struct (v5); fs from variable fs"], "types": {"NIRSCWHBO": 24, "NIRSCWHBR": 24}}
- aggregates over recordings: {'data_exact': 32, 'time_equal': 32, 'mne_ok': 32, 'optodes_differ_from_first_run': 0, 'pos_dim_0': 32, 'events_from_reader_stim': 32}

## Tree (top level + first subject; tree total 165 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-p001
- sub-p002
- sub-p003
- sub-p004
- sub-p005
- sub-p006
- sub-p007
- sub-p008
- sub-p009
- sub-p010
- sub-p011
- sub-p012
- sub-p013
- sub-p014
- sub-p015
- sub-p016
- sub-p017
- sub-p018
- sub-p019
- sub-p020

## dataset_description.json
```
{
  "Name": "tai chi meditation data_Qi (fNIRS)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Guan, Shuo"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17632/y7c53h45jw",
    "https://data.mendeley.com/datasets/y7c53h45jw"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "fc1fc6c232",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.17632/y7c53h45jw",
      "URL": "https://data.mendeley.com/datasets/y7c53h45jw"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release (see SourceDatasets)."
}

```
## participants.tsv
```
participant_id
sub-p001
sub-p002
sub-p003
sub-p004
sub-p005
sub-p006
sub-p007
sub-p008
sub-p009
sub-p010
sub-p011
sub-p012
sub-p013
sub-p014
sub-p015
sub-p016
sub-p017
sub-p018
sub-p019
sub-p020
sub-p021
sub-p022
sub-p023
sub-p024
sub-p025
sub-p026
sub-p027
sub-p028
sub-p029
sub-p030
sub-p031
sub-p032

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# tai chi meditation data_Qi (fNIRS)

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Data on hemodynamic parameters of resting and tai chi meditation states in long-term tai Chi practitioners were collected using

## Source

- Repository: mendeley (mendeley:y7c53h45jw)
- Dataset DOI: https://doi.org/10.17632/y7c53h45jw
- URL: https://data.mendeley.com/datasets/y7c53h45jw
- Authors (from the source dataset description; the repository account list differs): Guan, Shuo
- Publication year: 2021
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)

## Contents of this copy

- Recordings converted: 32 of 32 selected (table files in the release); subjects: 32; total duration: 2.133 h.
- fNIRS recording files found by the census, by format: {'table': 32}. Only the table files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'mat': 32}. They stay available from the source repository.
- Tasks (BIDS task labels): unknown.
- Signal type (census): Hb concentration (table names/headers).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWHBO': 768, 'NIRSCWHBR': 768}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 32 converted subjects. No per-subject demographic table was found in the release, so only participant_id is given.

## Conversion

- NIRS-KIT-style MATLAB structs were written to SNIRF 1.1. Hemoglobin columns became processed channels (SNIRF dataType 99999 with dataTypeLabel HbO/HbR/HbT; BIDS types NIRSCWHBO/NIRSCWHBR, HbT as MISC); values are unchanged. Source/detector indices are the transmitter/receiver of each channel label stored in the source struct; no positions are stored (optodes n/a).
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 32 of 32 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: NIRS-KIT-style MATLAB struct (v5); fs from variable fs; probe wavelengths [757.5, 852.0] nm from the struct field wavelength; source/detector of each channel from the struct channel labels (Rx<d>-Tx<s>: 10 sources, 8 detectors).

## Optode positions

- The converted recording files carry no optode positions. Probe layouts or positions kept in other files of the release (for example probeInfo.mat or layout files) are not converted; optodes.tsv lists the optodes with n/a coordinates.
- Census position class: (e) none.

## Events

- 0 events over all runs.
- The converted files carry no events. The MATLAB structs contain no stimulus or state markers (no vector_onset); which state (rest or tai chi meditation) each file covers is not stated in the release.

## Known gaps

- no associated paper identified.
- The same recordings are also published as Mendeley Data kgrgzn32g9 (doi:10.17632/kgrgzn32g9); not deposited separately..
- The meaning of 'A-C' in the source file names is not documented..


```
## sample sub-p001/nirs/sub-p001_task-unknown_nirs.json
```
{
  "TaskName": "unknown",
  "SamplingFrequency": 10.0,
  "NIRSChannelCount": 48,
  "NIRSSourceOptodeCount": 10,
  "NIRSDetectorOptodeCount": 8,
  "RecordingDuration": 240.0,
  "RecordingType": "continuous",
  "SourceWavelengths_nm": [
    757.5,
    852
  ],
  "SourceDetectorDistance_as_stored": 3,
  "DPF": 6,
  "DPFCorrection": "none"
}

```
## sample sub-p001/nirs/sub-p001_task-unknown_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 hbo	NIRSCWHBO	S1	D1	n/a	n/a	good
S1_D1 hbr	NIRSCWHBR	S1	D1	n/a	n/a	good
S2_D1 hbo	NIRSCWHBO	S2	D1	n/a	n/a	good
S2_D1 hbr	NIRSCWHBR	S2	D1	n/a	n/a	good
S1_D2 hbo	NIRSCWHBO	S1	D2	n/a	n/a	good
S1_D2 hbr	NIRSCWHBR	S1	D2	n/a	n/a	good
S3_D1 hbo	NIRSCWHBO	S3	D1	n/a	n/a	good
S3_D1 hbr	NIRSCWHBR	S3	D1	n/a	n/a	good
S2_D3 hbo	NIRSCWHBO	S2	D3	n/a	n/a	good
S2_D3 hbr	NIRSCWHBR	S2	D3	n/a	n/a	good
S3_D2 hbo	NIRSCWHBO	S3	D2	n/a	n/a	good
S3_D2 hbr	NIRSCWHBR	S3	D2	n/a	n/a	good
S3_D3 hbo	NIRSCWHBO	S3	D3	n/a	n/a	good
S3_D3 hbr	NIRSCWHBR	S3	D3	n/a	n/a	good
S4_D2 hbo	NIRSCWHBO	S4	D2	n/a	n/a	good
S4_D2 hbr	NIRSCWHBR	S4	D2	n/a	n/a	good
S3_D4 hbo	NIRSCWHBO	S3	D4	n/a	n/a	good
S3_D4 hbr	NIRSCWHBR	S3	D4	n/a	n/a	good
S5_D3 hbo	NIRSCWHBO	S5	D3	n/a	n/a	good
S5_D3 hbr	NIRSCWHBR	S5	D3	n/a	n/a	good
S4_D4 hbo	NIRSCWHBO	S4	D4	n/a	n/a	good
S4_D4 hbr	NIRSCWHBR	S4	D4	n/a	n/a	good
S5_D4 hbo	NIRSCWHBO	S5	D4	n/a	n/a	good
S5_D4 hbr	NIRSCWHBR	S5	D4	n/a	n/a	good
S7_D5 hbo	NIRSCWHBO	S7	D5	n/a	n/a	good
S7_D5 hbr	NIRSCWHBR	S7	D5	n/a	n/a	good
S6_D5 hbo	NIRSCWHBO	S6	D5	n/a	n/a	good
S6_D5 hbr	NIRSCWHBR	S6	D5	n/a	n/a	good
S7_D7 hbo	NIRSCWHBO	S7	D7	n/a	n/a	good
S7_D7 hbr	NIRSCWHBR	S7	D7	n/a	n/a	good
S8_D5 hbo	NIRSCWHBO	S8	D5	n/a	n/a	good
S8_D5 hbr	NIRSCWHBR	S8	D5	n/a	n/a	good
S6_D6 hbo	NIRSCWHBO	S6	D6	n/a	n/a	good
S6_D6 hbr	NIRSCWHBR	S6	D6	n/a	n/a	good
S8_D7 hbo	NIRSCWHBO	S8	D7	n/a	n/a	good
S8_D7 hbr	NIRSCWHBR	S8	D7	n/a	n/a	good
S8_D6 hbo	NIRSCWHBO	S8	D6	n/a	n/a	good
```
## sample sub-p001/nirs/sub-p001_task-unknown_events.tsv
```

```
## sample sub-p001/nirs/sub-p001_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	n/a	n/a	n/a	n/a	n/a	n/a
S2	source	n/a	n/a	n/a	n/a	n/a	n/a
S3	source	n/a	n/a	n/a	n/a	n/a	n/a
S4	source	n/a	n/a	n/a	n/a	n/a	n/a
S5	source	n/a	n/a	n/a	n/a	n/a	n/a
S6	source	n/a	n/a	n/a	n/a	n/a	n/a
S7	source	n/a	n/a	n/a	n/a	n/a	n/a
S8	source	n/a	n/a	n/a	n/a	n/a	n/a
S9	source	n/a	n/a	n/a	n/a	n/a	n/a
S10	source	n/a	n/a	n/a	n/a	n/a	n/a
D1	detector	n/a	n/a	n/a	n/a	n/a	n/a
D2	detector	n/a	n/a	n/a	n/a	n/a	n/a
D3	detector	n/a	n/a	n/a	n/a	n/a	n/a
D4	detector	n/a	n/a	n/a	n/a	n/a	n/a
D5	detector	n/a	n/a	n/a	n/a	n/a	n/a
D6	detector	n/a	n/a	n/a	n/a	n/a	n/a
D7	detector	n/a	n/a	n/a	n/a	n/a	n/a
D8	detector	n/a	n/a	n/a	n/a	n/a	n/a

```
## sample sub-p001/nirs/sub-p001_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "The source file stores no optode positions; optodes.tsv coordinates are n/a."
}

```
