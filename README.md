# Nano STT

**[Try it in a browser](https://andrewmayneprojects.github.io/nano-stt/?try=1)** · [Listen to examples](https://andrewmayneprojects.github.io/nano-stt/) · [Download the apps](https://andrewmayneprojects.github.io/nano-stt/#files)

We wanted to see how small we could make a useful English speech-to-text model. We used GPT-6.3 Astra in persistent mode to run a series of experiments, starting with [AuroraASR-1M](https://huggingface.co/AuroraAI-Research/AuroraASR-1M) by AuroraAI Research.

Aurora's 8-bit weights alone take up 1,056,232 bytes. Could we fit an entire browser app into 500,000 bytes and improve recognition accuracy?

## What we found

Nano STT 500K fits in a single **499,861-byte HTML file**. It transcribes microphone recordings and audio files offline. On the same 2,703 LibriSpeech dev-clean recordings, it made **38.9% fewer word errors** than Aurora INT8 with its published decoder.

| Recognizer | File size | Word errors | Word error rate |
|---|---:|---:|---:|
| AuroraASR-1M INT8, standard decoder | 1,056,232 bytes of weights | 6,189 | 11.29% |
| Nano STT 500K | 499,861 bytes for the app | 3,784 | 6.91% |
| Nano STT 1M | 999,147 bytes for the app | 2,675 | 4.88% |

We also built the 1 MB version to see what a larger language model could do. Both Nano STT results use full search. We scored all three systems against the same 54,798 English-normalized words from 40 readers. We used dev-clean to select builds.

On the harder dev-other recordings, the 500K and 1M apps scored 18.06% and 13.92% word error respectively. We kept those 33 readers out of build selection. Spontaneous conversation remains a limitation. On 12,643 AMI meeting clips, the 1M version had a 50.72% word error rate. We didn't evaluate the 500K release on that set. [Results and scoring methods](results/README.md)

<details>
<summary>View word error rates and file sizes</summary>

![LibriSpeech dev-clean word error rates for Nano STT, Aurora and Moonshine, and the space each component takes in the two Nano STT apps](results/charts.png)

</details>

## How we fit it into 500 KB

An early version of our acoustic model took up 466,260 bytes. That left 33,740 bytes for everything else. We wanted to see whether we could get better results by shrinking the acoustic model further and spending the extra space on a language model.

We kept Aurora's tokenizer and fine-tuned its acoustic model with human transcripts and guidance from a larger speech recognizer. During training we rounded the weights to the precision the finished app would use. That let the model learn to make accurate predictions with compressed weights.

### The 73 KB language model

A speaker reads a recipe in clip `1919-142785-0044`. Here’s an excerpt from the [saved transcripts](results/dev-clean.json.gz).

| System | Transcript excerpt |
|---|---|
| Aurora INT8 | boil for five minutes **mins** it very small |
| Nano STT 500K | boil for five minutes **mince** it very small |

Aurora's standard decoder picks the highest-scoring token at each step. Our decoder can keep up to 320 possible transcriptions in full mode. As it extends each one, it combines evidence from the sound, the spelling and the words so far. The example above reflects the entire system, including the changes to the acoustic model.

We trained our own **176,896-parameter Transformer** using a larger language model as a teacher. Each of its three blocks runs twice. The two passes share their largest weight matrices, giving us six layers of computation while storing only three sets of those matrices. The [packed language model](models/500K/language.bin) occupies 73,188 bytes.

| Component | Bytes in the 500K app |
|---|---:|
| Acoustic model and vocabulary | 379,346 |
| Language model | 73,188 |
| Spelling data | 21,790 |
| Decoder, interface, startup code, license and packing | 25,537 |
| **Total** | **499,861** |

These sizes describe the downloaded file. The recognizer uses additional memory while running. [Build details and both size breakdowns](BUILD.md)

## [Try it in a browser](https://andrewmayneprojects.github.io/nano-stt/?try=1)

Choose **Record** or **Choose audio file**, then select **Transcribe**. The 500 KB and 1 MB apps transcribe the same recording. If you enter the words you said, the page highlights any differences.

### Listen to the examples

[Play one of 48 recordings](https://andrewmayneprojects.github.io/nano-stt/) and compare the saved transcripts. In the first one, the speaker says “she was in mourning.” The 500K app transcribes the last word as “morning.”

![Both transcripts for the clip ending in “she was in mourning”](results/comparison.png)

### Use an app offline

[Download the 500 KB or 1 MB app](https://andrewmayneprojects.github.io/nano-stt/#files). Open the downloaded HTML file in a browser with WebAssembly SIMD support. Choose **Open audio** or **Record**. You can edit the transcript and save it before closing the tab.

The HTML contains binary data, so resaving it in a text editor can corrupt the model. If your browser blocks microphone access for local files, open a recording or use the [local server](#local-server).

### Local server

From the repository root, run

```sh
python3 -m http.server 8000 --bind 127.0.0.1
```

Open [the comparison](http://127.0.0.1:8000/docs/) or [the standalone files](http://127.0.0.1:8000/apps/).

## Reproduce the release

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python build.py --check
python3 check_scores.py
node verify.mjs
```

The build uses Python 3.10+ and Zopfli. Node 22+ runs the packaged workers on the examples. The downloads need neither dependency. This repository contains inference weights, runtime sources, packaged WebAssembly, the offline comparison and evaluation data. It omits training audio, teacher checkpoints and the full training pipeline.

See [LICENSE](LICENSE) and [NOTICE](NOTICE) for the Apache 2.0 license, upstream credits, data and fonts.

## Running on a phone

We tested the 500K recognizer on 84 clips totaling 8 minutes and 35 seconds of speech. A native iPhone Air test app transcribed them in **9.26 seconds**. The browser version in WebKit on the same phone took **38.71 seconds**. Timings start with the model loaded and audio in memory. The native test app is separate from the HTML download. [Device measurements](results/performance.md#500k-timing-tests)

## Running in a Cloudflare Worker

We also tried transcribing [a 69-minute episode of *Weird Things*](https://weirdthings.com/2026/03/real-time-ai-speeds-code-models-bio-hacking-and-movie-picks/) directly from an R2 bucket. One Worker decoded sections of the MP3 and another ran Nano STT 500K on the CPU. With up to 20 requests in parallel, fast mode produced a rough draft in 27.6 seconds.

At that rate, we estimate about $5 in usage fees per 1,000 hours of similar audio, excluding the monthly subscription and storage. Fast mode considers fewer candidate transcripts. On LibriSpeech dev-clean, its word error rate was 7.48% versus 6.91% in full mode. [Measurements and cost calculation](results/performance.md#cost-estimates)
