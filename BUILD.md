# Release build

Run commands from the repository root with Python 3.10 or newer. Install the dependency in [requirements.txt](requirements.txt) in a virtual environment. No training, download of weights or inference is required to build the apps.

| Command | Effect |
|---|---|
| `python build.py --check` | Assemble the two HTML files and the comparison page in memory and compare every byte with the committed copies. |
| `python build.py` | Recreate the three files in [apps](apps/) and [docs](docs/). |
| `python build.py --site-only` | Rebuild the page from the existing verified apps, using only the Python standard library. |
| `node verify.mjs` | Verify the payloads, embedded licenses and exported downloads. Run the shipped workers on 48 examples each. |
| `python check_scores.py` | Recount dev-clean edits from stored text and check the other panels by summing results by speaker. |
| `shasum -a 256 -c SHA256SUMS` | Check the distribution against the file manifest. |

## Inputs

* [models](models/) contains each model’s packed inference weights and spelling data. The acoustic file also contains the vocabulary.
* [src](src/) contains the actual HTML, JavaScript, configuration and WebAssembly inputs used for packaging. Each HTML shell contains a placeholder for its encoded body. The lengths and integrity values in the shells are specific to this release.
* [reference](reference/) contains formatted JavaScript and the core C implementation for reading. The C code predates build-specific transformations and generated constants. The exact shipped modules are the `decoder.wasm` files in `src`. Their WAT disassembly is included for inspection. The release build takes these modules as input. It does not recompile the C or reassemble the disassembly.
* [site](site/) contains the comparison code, fonts, charts and a gzip file with sample PCM, IDs, references, approximate playback cues and saved outputs. The order of the two transcript strings in each example is 500K, then 1M.

## Packaging

The worker receives six length-prefixed fields. Each uses a little-endian 32-bit byte count. They hold the settings, acoustic weights, an empty optional second acoustic stream, language weights, spelling data and compressed WebAssembly. The UI document, application JavaScript and recognition worker occupy a separate compressed block. The license follows the model block.

The loader decodes the binary data from a base-255 alphabet that excludes carriage returns, checks the payload hash and loads the worker. The HTML must be transferred without text conversion. [manifest.json](manifest.json) lists the file, worker, model and payload hashes. The build is pinned to these exact inputs. Editing the model or standalone app requires generating new shell lengths, digests and benchmark evidence.

### File sizes in bytes

| Component | 500K | 1M |
|---|---:|---:|
| Acoustic model and vocabulary | 379,346 | 533,923 |
| Language model | 73,188 | 370,307 |
| Spelling data | 21,790 | 59,064 |
| Decoder, interface, license and packing | 25,537 | 35,853 |
| **Total** | **499,861** | **999,147** |

## Recognition

The browser converts input to 16 kHz mono. A quantized acoustic model scores word pieces at slightly different timing offsets. The decoder searches candidate sequences with a language model and spelling scores. The packaged 500K search can keep 320 candidates and 1M can keep 224. The comparison sends each recognizer the same recording and follows its own standalone split limits of 40 seconds and 32.75 seconds respectively. Longer recordings are cut near low-energy points.

The two releases use the frozen workers from `viewMemoryLive` and `eightfollow75`. For this distribution we changed UI labels, download names and footer text. The embedded recognition workers and voice payloads are byte-identical to the evaluated copies. The original full-file hashes appear as `verified_sha256` in the manifest. The separate `sha256` fields refer to the Nano STT files here.
