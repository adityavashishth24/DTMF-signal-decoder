# FFT-Based DTMF Signal Decoder

A coursework-based MATLAB implementation of dual-tone multi-frequency (DTMF) signal generation and multi-symbol recognition under Gaussian tone noise and variable timing conditions.

**Course:** Digital Signal Processing Laboratory, IIIT Guwahati  
**Original experiment:** March 2026 (Lab 6)

## Objective

Recognize telephone keypad symbols by detecting their characteristic pairs of frequencies. The project illustrates signal segmentation, windowing, spectral analysis and recognition from noisy synthetic signals.

## Signal model

Each keypad symbol is represented by two simultaneous sinusoids sampled at 8 kHz. The original generator uses the following frequency pairs:

| Row / column (Hz) | 1209 | 1336 | 1477 |
| --- | --- | --- | --- |
| 697 | 1 | 2 | 3 |
| 770 | 4 | 5 | 6 |
| 852 | 7 | 8 | 9 |
| 941 | * | 0 | # |

Tone durations vary randomly from 100 to 200 ms; silent gaps vary from 50 to 80 ms. Gaussian noise is added to the tones according to their measured power and the requested SNR. Gaps remain noise-free in this model.

## Processing pipeline

1. Generate a synthetic sequence of DTMF tones.
2. Threshold the absolute signal at 10% of its maximum magnitude.
3. Smooth the binary mask using a 100-sample moving average and identify active intervals.
4. Discard segments shorter than 80 ms.
5. Apply a symmetric Hamming window and compute the FFT.
6. Select the strongest expected row and column frequency bins and recover the corresponding keypad symbol.

## Historical observation

The original Lab 6 script and saved spectrum plot document successful recovery of one six-digit sequence at 30 dB SNR. This is one successful example, not a statistical accuracy estimate. The original screenshot and sequence are omitted because the sequence may contain personal information. No 95% accuracy claim is made.

## Verified MATLAB results (December 2026)

The author ran the seeded demonstration and the randomized SNR sweep locally in MATLAB. The demonstration recovered the synthetic sequence `123456` exactly at 30 dB SNR.

| Tone SNR (dB) | Exact matches / trials | Exact sequence accuracy | Correct detected length |
| ---: | ---: | ---: | ---: |
| -10 | 196 / 200 | 98% | 98.5% |
| -5 | 199 / 200 | 99.5% | 99.5% |
| 0 | 200 / 200 | 100% | 100% |
| 5 | 200 / 200 | 100% | 100% |
| 10 | 200 / 200 | 100% | 100% |
| 15 | 200 / 200 | 100% | 100% |
| 20 | 200 / 200 | 100% | 100% |
| 25 | 200 / 200 | 100% | 100% |
| 30 | 200 / 200 | 100% | 100% |

Across the nine equally sampled SNR settings, 1,795 of 1,800 sequences were recovered exactly (99.72% observed aggregate accuracy). At -10 dB the decoder recovered 196 of 200 sequences. No errors were observed in the 1,400 trials at 0–30 dB; this does not establish perfect population accuracy or performance in real acoustic channels.

![SNR sweep accuracy reconstructed from the uploaded MATLAB CSV](results/snr_accuracy.svg)

The accuracy graph was reconstructed from the uploaded numerical results during portfolio preparation because the uploaded MATLAB accuracy PNG was blank. The axis is zoomed to show small differences. The following two figures are the author's original MATLAB exports from the seeded demo.

### Frequency spectrum

![FFT spectrum for the six decoded keypad symbols](dtmf_spectrum.png)

### Generated waveform

![Synthetic six-tone DTMF waveform](dtmf_waveform.png)

[Measured results (CSV)](snr_sweep.csv) · [Reconstructed accuracy plot](results/snr_accuracy.svg)

## Reproduce and extend the experiment

Open MATLAB (a version supporting `movmean` and tables) in the repository root.

- Run `run_demo` for a seeded synthetic six-digit example, decoded output and spectrum/waveform plots.
- Run `run_snr_sweep` for 200 random six-symbol sequences at each of nine SNR levels from -10 to 30 dB (1,800 sequence trials in total). It reports exact sequence recovery and correct detected length separately, plots both metrics, and saves `results/snr_sweep.csv`.

An exact match requires the entire sequence to be recovered in order with no missing, extra or substituted symbols. The sweep is a portfolio extension to the original March 2026 experiment. The author has executed it locally in MATLAB and uploaded the measured CSV. The observed accuracy applies to this particular synthetic noise model and seeded experiment.

## Repository layout

```text
.
├── README.md
├── run_demo.m
├── run_snr_sweep.m
├── src/
│   ├── TouchToneDialler.m
│   ├── dtmf_decode_no_plot.m
│   └── touch_tone_decoder.m
└── results/
    ├── historical_observation.md
    └── snr_accuracy.svg

```

Additional uploaded artifacts at repository root: `snr_sweep.csv`, `dtmf_spectrum.png`, `dtmf_waveform.png` and `snr_accuracy.png` (blank export; superseded by the reconstructed SVG).

## Limitations and further investigation

- Global amplitude thresholding can miss or fragment tones, particularly at low SNR or unequal tone levels.
- Silent gaps contain no noise; real acoustic or telephone channels can have background noise, interference and frequency distortion throughout.
- Nearest-bin FFT classification forces a keypad decision for accepted segments; it does not explicitly reject invalid tone pairs.
- The receiver currently supports the standard 12-key layout and a fixed sampling rate of 8 kHz.
- Future work could compare energy-based segmentation, Goertzel detection and confidence thresholds on the same randomized test set.

## Academic provenance

The tone generator and single-symbol FFT classifier originate from the author's March 2026 DSP laboratory coursework, completed with AI assistance. The sequence decoder retains the original segmentation and detection logic, with portfolio changes for optional plotting, row-vector normalization, empty-input handling and an explicit Hamming window. The demo, SNR sweep and documentation were prepared with AI assistance. The author subsequently executed the demo and sweep locally and uploaded the measured CSV and demonstration plots. The accuracy SVG was reconstructed from that CSV with AI assistance. Original course handouts, reports and screenshots are not redistributed; publication permissions should be confirmed before making the repository public.
