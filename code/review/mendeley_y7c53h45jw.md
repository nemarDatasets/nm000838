VERDICT: FIX

# QA review: mendeley_y7c53h45jw (tai chi meditation, NIRS-KIT-style .mat, 32 subjects)

## Summary
32 files `sub<Letters>_A-C_converted_data.mat` (24 channels, HbO/HbR, 10 Hz, 240 s each) became 32 single-recording subjects. Data and time round trips are exact, and the subject grouping (one letter code per file, A..AG without AF) is plausible. Every source struct also has `nirs_data.label` with the real receiver-transmitter pair of each channel (e.g. `Rx1-Tx2`, 10 Tx / 8 Rx). The reader discards it and writes invented S<k>_D<k> optodes. Wavelengths, distance and DPF are dropped too, and the README calls the 32 converted .mat files "not converted".

## Findings

### P1-1 Channel source/detector identity discarded although stated in the source (readers_vendor.py:108-115)
- Evidence: all 32 structs have the fields `oxyData, dxyData, nch, fs, wavelength, distance, DPF, DPF_correction, label, optodeposition, optodelabel`, and every file has the same `label` array: 24 entries `Rx<d>-Tx<s>` (Tx 1-10, Rx 1-8). The output has `S1_D1 ... S24_D24`, nirs.json NIRSSourceOptodeCount 24 / NIRSDetectorOptodeCount 24, and optodes.tsv lists S1..S24 and D1..D24. Both the counts and the pairing are wrong. The README says "source/detector indices are channel numbers".
- Fix (NEEDS_CODE): in read_nirskit_mat, when `label` has one `Rx(\d+)-Tx(\d+)` (or `S\d+-D\d+`) entry per channel, use Tx as the source and Rx as the detector, and set ns/nd from the max indices. Keep the current fallback otherwise. `optodeposition`/`optodelabel` are empty in all files, so optodes n/a stays correct.

### P2-2 Acquisition parameters in the source dropped
- Evidence: `wavelength = [757.5 852]`, `distance = 3` for all 24 channels, `DPF = [6 6 6 6]`, `DPF_correction = 'none'`. These are identical in all 32 files. SNIRF probe/wavelengths is empty and nirs.json has none of them.
- Fix: config `sidecar_extra` (see PROPOSED_CONFIG; the distance unit is not stated, so label it "as stored"), plus NEEDS_CODE to write probe/wavelengths from `wavelength` (same as the figshare_collection_5249930 review).

### P2-3 README "not converted: {'mat': 32}" is false
- Evidence: the census inventory has exactly 32 .mat files, and all 32 were converted. Same dataset_text bug as in figshare_collection_5249930 (generic:mat counted as "other").
- Fix (NEEDS_CODE): exclude the selected recordings from the "Other files" counts.

### P2-4 Duplicate release not mentioned
- Evidence: the census CSV row for `mendeley:kgrgzn32g9` ("resting and tai chi meditation study_Qi", same creator) is marked "content duplicate of mendeley:y7c53h45jw". The deposit should say so, to avoid a double deposit and double counting.
- Fix (config): add to `known_gaps` ("The same recordings are also published as Mendeley Data kgrgzn32g9 (doi:10.17632/kgrgzn32g9); not deposited separately.") and make sure the kgrgzn32g9 conversion is not deposited as well.

### P3-5 Task and condition not described
- The description covers "resting and tai chi meditation states". Each file is one 240 s segment, and the `A-C` part of the file names is not explained in the release (no readme). Keep task `unknown`, and add `events_note`/known gap: which state each file covers is not stated, and the struct has no `vector_onset`.

### P3-6 Author capitalisation
- `Authors: ["shuo guan"]` is the repository string as given. Optional `authors: ["Guan, Shuo"]`.

## Privacy
- The source codes are letter pseudonyms inside the file names. They were relabelled p001..p032 (no source codes in the outputs). The structs have no `subject` field. sub-p001 SNIRF metaDataTags (h5py) carry no dates: MeasurementDate/Time `unknown`, SubjectID p001. No findings.

## Checks performed
- Packet, config, subject_map (lengths only), census rec (32 paths, fs, durations, exts) and census CSV rows (duplicate note).
- scipy read of all 32 source .mat files in the download dir (field set, label, wavelength, distance, DPF, optode fields; one distinct layout).
- Read read_nirskit_mat (readers_vendor.py:85-140): it ignores label/wavelength/distance/DPF.
- Gate: validator 0 errors; 32/32 exact round trip (independent re-read of the output vs the source arrays); events 0 = 0 (no vector_onset in the source, consistent); privacy 0.

## Not covered
- Hb unit (not stated; n/a correct); MNE load (coordinator); whether `A-C` encodes a condition contrast (no documentation in the release).

## NEEDS_CODE
- P1-1 parse `nirs_data.label` Rx/Tx pairs into source/detector indices.
- P2-2 write `nirs_data.wavelength` to SNIRF probe/wavelengths.
- P2-3 README "Other files" counts exclude the converted files.

## PROPOSED_CONFIG
```json
{
 "reader": "nirskit_mat",
 "include_regex": "(?i)\\.mat$",
 "subjects_expected": 32,
 "subjects_evidence": "32 files sub<code>_A-C_converted_data.mat, one letter code each (A..Z, AA..AE, AG)",
 "authors": ["Guan, Shuo"],
 "sidecar_extra": {"SourceWavelengths_nm": [757.5, 852], "SourceDetectorDistance_as_stored": 3, "DPF": 6, "DPFCorrection": "none"},
 "events_note": "The MATLAB structs contain no stimulus or state markers (no vector_onset); which state (rest or tai chi meditation) each file covers is not stated in the release.",
 "known_gaps": [
  "The same recordings are also published as Mendeley Data kgrgzn32g9 (doi:10.17632/kgrgzn32g9); not deposited separately.",
  "The meaning of 'A-C' in the source file names is not documented."
 ]
}
```
