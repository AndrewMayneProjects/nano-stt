# Nano STT

Two English speech recognizers, each packaged as one HTML file. The size limit includes the neural networks, vocabulary, spelling data, WebAssembly decoder, interface, startup code and license.

| Download | Complete file | LibriSpeech dev-clean | LibriSpeech dev-other |
|---|---:|---:|---:|
| [Nano STT 500K](apps/Nano-STT-500K.html) | 499,861 bytes | 6.91% | 18.06% |
| [Nano STT 1M](apps/Nano-STT-1M.html) | 999,147 bytes | 4.88% | 13.92% |

The percentages are English-normalized word error rates. We chose both builds using dev-clean. The 33 readers in dev-other were held out of that selection. [Results and scoring](results/README.md)

## Run a file

Download either HTML file using **Download raw file** on GitHub. Open it in a current browser with WebAssembly SIMD. Choose **Open audio** or **Record**. The recordings append to an editable transcript. Save the text before closing the tab.

Both files work offline. The HTML contains binary data, so opening and resaving it with a text editor can corrupt the model. Browser memory use is higher than the file size. If microphone permissions are unavailable for local files, use a file upload or run the local server below.

## Compare the two

Open [docs/index.html](docs/index.html) from the downloaded repository. The comparison includes both apps and 48 recordings. The first clip ends with “she was in mourning.” The smaller build returns “morning.” The larger build returns “mourning.”

![Comparison of the two transcripts for LibriSpeech clip 174-168635-0014](results/comparison.png)

The examples replay previously saved transcripts. **Record or open a file** and **Transcribe** run the two workers on the same input. The reference field is optional and serves only for scoring.

From a local clone you can also run

```sh
python3 -m http.server 8000 --bind 127.0.0.1
```

Open [the comparison](http://127.0.0.1:8000/docs/) or [the two standalone files](http://127.0.0.1:8000/apps/).

## What changes with the extra space?

| Component | 500K | 1M |
|---|---:|---:|
| Acoustic model and vocabulary | 379,346 | 533,923 |
| Language model | 73,188 | 370,307 |
| Spelling data | 21,790 | 59,064 |
| Decoder, interface, license and packing | 25,537 | 35,853 |

The largest increase goes to the language model. It scores competing word sequences. Both versions also evaluate several timing offsets of the recording. [Implementation and build instructions](BUILD.md)

## Where it struggles

On the harder reading set, 1M and Moonshine Tiny Streaming differed by six errors in 51,528 words. Conversation was a different result. On 12,643 AMI headset clips, 1M had 50.72% word error and Moonshine had 28.85%. We did not evaluate this 500K release on that panel. The AMI recordings had supplied boundaries. The apps do not identify speakers.

## Reproduce the release

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python build.py --check
python3 check_scores.py
node verify.mjs
```

The build uses Python 3.10+ and Zopfli. Node 22+ runs the packaged workers on the examples. The downloads need neither dependency. The repository contains inference weights, runtime sources, packaged WebAssembly, an offline comparison and evaluation data. It does not include training audio, teacher checkpoints or the full training pipeline.

Nano STT adapts [AuroraASR-1M](https://huggingface.co/AuroraAI-Research/AuroraASR-1M) by AuroraAI Research. See [LICENSE](LICENSE) and [NOTICE](NOTICE) for upstream credits, data and fonts.

Andrew Mayne
