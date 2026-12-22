# Speed and cost

## 500K timing tests

[Per-clip measurements in seconds](timings-500K.csv) cover 84 LibriSpeech dev-clean recordings from 40 readers. Together they contain 515.04 seconds of speech. Each run excluded four warm-up clips. To calculate speed relative to playback, divide total audio seconds by total elapsed seconds for that column.

| Runtime | Elapsed | Speed | Seconds per minute of audio |
|---|---:|---:|---:|
| iPhone Air, native | 9.26 s | 55.6× | 1.08 |
| iPhone Air, WebKit | 38.71 s | 13.3× | 4.51 |
| M5 Pro Mac, Chrome | 26.01 s | 19.8× | 3.03 |
| Cloudflare Workers, full search | 99.71 s | 5.2× | 11.62 |
| Cloudflare Workers, fast search | 30.30 s | 17.0× | 3.53 |

**Phone and Mac.** A physical iPhone Air running iOS 27.4 ran the browser worker in WKWebView and a native implementation in a separate test app. The phone stayed in the foreground with Low Power Mode off. The native app used weights expanded from the same frozen 500K model. The Mac ran the HTML file in Chrome 159. Timings start with the model loaded and prerecorded 16 kHz audio in memory. They end when the recognizer returns text. Live microphone latency, audio import, display and startup fall outside those measurements.

WebKit and Chrome reproduced all 84 archived transcripts. The native app matched 83. The two implementations spelled “Zingiber” differently on clip 1919-142785-0025 and both missed it. They had the same number of normalized errors, 89 in 1,452 words.

**Cloudflare.** We sent the same clips to the optimized WebAssembly Worker in Los Angeles, one at a time per model. The timer includes the upload, recognition and response. All 84 requests in each mode completed without retries. Speed varies by session. An earlier run in San Jose reached 3.44× with full search and 13.15× with fast search.

Fast search considers fewer possible transcripts. When we ran both modes locally on all 2,703 dev-clean recordings, the normalized word error rate was 6.91% for full search and 7.48% for fast search. The deployed Worker accepted clips up to 17 seconds and capped WebAssembly memory at 96 MiB. On the full development set, 113 clips exceeded that duration and 109 clips needed a higher memory ceiling for full search. The 84-clip HTTP test and the complete accuracy test cover different workloads.

## Cost estimates

We used the [Workers Standard usage rates](https://developers.cloudflare.com/workers/platform/pricing/) of $0.02 per million CPU milliseconds and $0.30 per million incoming requests. [R2 Standard](https://developers.cloudflare.com/r2/pricing/) charges $0.36 per million Class B reads. These are marginal costs in US dollars. They exclude the monthly subscription, included allowances, existing storage and the computer coordinating the requests. The Workers Paid plan starts at $5 a month and includes 30 million CPU milliseconds and 10 million requests. Actual charges depend on the account's other usage.

### Nano STT 500K on a full podcast

We ran both modes on [one episode of *Weird Things*](https://weirdthings.com/2026/03/real-time-ai-speeds-code-models-bio-hacking-and-movie-picks/) lasting 4,166.16 seconds. At the usage rate we observed in fast mode, **1,000 hours of similar audio would cost about $5.18**. The fast run used less than one cent of compute and requests. The 1,000-hour figure is an extrapolation.

A Worker fetched sections of the MP3 from R2 and decoded them. A second Worker transcribed the audio through a service binding. Both used standard Workers CPUs. A Mac scheduled up to 20 requests at once. We used identical 500K weights and audio boundaries. Fast mode uses the preview decoder. Full mode uses the final decoder.

| Measurement | Fast | Full |
|---|---:|---:|
| Elapsed, including retries | 27.62 s | 224.92 s |
| Parallel throughput | 150.86× | 18.52× |
| Sections with text | 496 of 496 | 496 of 496 |
| Reader CPU seconds | 24.639 | 24.908 |
| Recognizer CPU seconds | 258.041 | 2,102.823 |
| Incoming requests | 508 | 512 |
| R2 Standard reads | 508 | 512 |
| Estimated CPU cost | $0.005654 | $0.042555 |
| Request and R2 costs | $0.000335 | $0.000338 |
| **Estimated cost per episode** | **$0.005989** | **$0.042893** |
| **Estimated cost per hour of audio** | **$0.005175** | **$0.037064** |
| **Projected cost for 1,000 hours** | **$5.18** | **$37.06** |

Multiply the unrounded episode cost by 3,600 and divide by 4,166.16 for the cost per hour of audio. Fast mode used 282.67983 CPU seconds across both Workers. Its estimate in US dollars is

```text
episode = (282,679.83 × 0.02 + 508 × 0.30 + 508 × 0.36) / 1,000,000
        = 0.0059888766
1,000 hours = 0.0059888766 × 3,600,000 / 4,166.16 ≈ 5.18
```

**Requests and timing.** Each incoming request used one R2 read and one recognizer call. Cloudflare counts CPU from both Workers and charges the request fee only on the incoming request. There were 12 busy responses in fast mode and 16 in full mode. Two early routing failures in fast mode and four in full mode did not reach the Worker. The full run included a restart from saved results. Timings include all retries and the restart. The deployments ran at different times, so the elapsed-time difference also reflects scheduling and network conditions.

**Sampling check.** Cloudflare [extrapolates some analytics samples](https://developers.cloudflare.com/analytics/faq/graphql-api-inconsistent-results/). Two of 124 fast-mode rows and three of 554 full-mode rows had a sampling interval above one. We used the reported CPU totals and exact request counts. For a cross-check, we divided CPU and request counts in each row by its sampling interval, calculated mean CPU per status per Worker and applied those means to the observed request counts. The estimates were $0.00520 and $0.03675 per audio hour, respectively. Both methods round to 0.52¢ in fast mode and 3.7¢ in full mode.

**Transcript quality.** Both runs covered all 173,590 MP3 frames. All 495 audio fingerprints at section boundaries matched. We compared both transcripts with the same 13,247-word machine transcript after English normalization. Fast mode had 5,394 edits (40.72%) and full mode had 5,205 (39.29%). Of the 189 additional edits, 171 were substitutions, 16 were insertions and two were deletions. These numbers measure disagreement with another system. There is no human reference for the episode. On labeled LibriSpeech dev-clean, normalized word error rose from 6.91% to 7.48% in fast mode.

| Run | Measured inputs and calculations | Cloudflare counters |
|---|---|---|
| Fast | [Summary](500K-fast-podcast.json) | [Per-second usage](500K-fast-usage.csv) |
| Full | [Summary](500K-podcast.json) | [Per-second usage](500K-usage.csv) |

An earlier projection of $0.00753 per audio hour used a local M5 Pro running full search on 80 short clips. The deployed full-mode podcast run used about five times as much CPU per minute of speech. The hardware, recordings and request pattern differed.

### 1 MB podcast runs on Cloudflare

We used [a 69-minute, 26-second episode of Weird Things](https://weirdthings.com/2026/03/real-time-ai-speeds-code-models-bio-hacking-and-movie-picks/). One Worker read byte ranges from a 99,995,098-byte MP3 in R2 and decoded them to 16 kHz mono audio. A service binding passed the samples to the recognizer Worker. A Mac coordinated up to 20 requests at a time. The reader handled this recording's MP3 layout. It was separate from the recognizer.

| Run | Elapsed, including retries | Throughput | Estimated usage cost |
|---|---:|---:|---:|
| Earlier 1 MB build | 6 min 14 s | 11.13× | $0.0546 per episode |
| Optimized release model | 4 min 24 s | 15.77× | No matching CPU measurement |

For the earlier run, Cloudflare reported 2,672.20 CPU seconds across the two Workers. The counters covered 805 of 813 reader calls and 809 of 818 recognition calls. We estimated 31.68 additional CPU seconds for the missing calls using the mean for each Worker and response status. Internal calls contributed CPU time. We counted only incoming requests for the request fee.

| Earlier run | Estimated cost |
|---|---:|
| 2,703.89 CPU seconds | $0.054078 |
| 813 incoming requests | $0.000244 |
| 813 R2 reads | $0.000293 |
| **Total for the episode** | **$0.0546** |

The faster run completed all 496 sections in 506 requests. Audio fingerprints matched across all 495 joins. The result was a rough draft. It differed from the archive's machine transcript by 37.4% after normalization. Neither transcript is a human reference, so this number cannot establish the episode's word error rate. [Accuracy on labeled speech](README.md)
