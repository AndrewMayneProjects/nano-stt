# Accuracy

Each result pools edits over audio clips. The denominator is the word count after applying the same scoring rule to the references. A one-word replacement, omission or insertion costs one edit. The primary rule uses Whisper EnglishTextNormalizer (openai-whisper 20240930) on both sides of each clip. Original scoring uses lowercase LibriSpeech words with apostrophes, or lowercasing and whitespace cleanup on AMI. The latter retains punctuation and can penalize Moonshine’s formatting.

| Dataset | Clips | Readers | 500K | 1M | Moonshine Tiny Streaming | AuroraASR-1M INT8 |
|---|---:|---:|---:|---:|---:|---:|
| LibriSpeech dev-clean | 2,703 | 40 | 6.91% | 4.88% | 5.32% | 11.29% |
| LibriSpeech dev-other | 2,864 | 33 | 18.06% | 13.92% | 13.93% | 22.35% |
| AMI headset meetings | 12,643 | 16 | — | 50.72% | 28.85% | — |

The table uses normalized scoring. A dash means there is no measurement here. [Full scores](scores.csv) includes both scoring rules, exact counts, file sizes and decoding details.

## Interpreting the numbers

* **Dev-clean** guided training decisions and selection. These are development results. The comparison page’s audio examples come from this set.
* **Dev-other** used readers reserved from selection. 1M made 7,174 normalized errors and Moonshine made 7,180. The paired 95% reader interval for 1M minus Moonshine runs from −1.03 to +0.95 percentage points. The data support a tie. In a check that removed wording shared with our training transcripts or book text, the rates were 14.30% and 14.16% respectively. Unknown upstream training exposure remains possible.
* **AMI** used the [Edinburgh CSTR individual headset test split](https://huggingface.co/datasets/edinburghcstr/ami/tree/46f28f2503e2ec48f8867a84eef356c70476beab/ihm). Each system received the same segments, with 89,562 normalized reference words. 1M made more errors for all 16 speakers. The set measures speech inside supplied segments. It does not measure continuous recording, speaker separation or microphone capture.

Moonshine used its whole-utterance routine, with voice activity detection disabled, 6.5 tokens per second and no additional silence. Its eight standard English model files total 45,398,523 bytes. Aurora’s INT8 weights take 1,056,232 bytes. Dev-clean uses the published greedy Aurora decoder. The dev-other reference uses the project’s two-offset beam-six decoder with the INT8 weights. Decoder changes matter when interpreting the results. Nano sizes count complete HTML apps, while the external sizes count only the files just described.

The full benchmark runs used the actual embedded JavaScript and WebAssembly workers under Node. Packaging changes for this release preserved those workers and model payloads exactly. Browser checks cover both app downloads and file input. All scores apply to the evaluated recordings and conditions.

## Recount

[dev-clean.json.gz](dev-clean.json.gz) contains one row per clip with an ID, English-normalized strings and original scoring strings. Within each group the order is reference, 1M, 500K, Moonshine and Aurora. [speakers.csv](speakers.csv) contains word and error totals for each reserved reader and scoring method. No meeting audio or meeting transcripts are included. Run `python3 check_scores.py` from the repository root to check the totals independently of the inference runtime.
