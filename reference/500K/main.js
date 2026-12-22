const e = (e) => document.getElementById(e),
  t = e("record"),
  n = e("open"),
  o = e("listen"),
  a = e("status"),
  r = e("text"),
  i = e("wave"),
  l = e("deck"),
  c = e("phrase"),
  s = 16e3,
  d = [
    "Please leave the window open.",
    "The magician lost his watch.",
    "Snow fell on the river at dawn.",
  ];
let h,
  u,
  f,
  p,
  g,
  m,
  w,
  y,
  b,
  v,
  C,
  x,
  M,
  k = !1,
  T = !1,
  R = 0,
  L = !1,
  A = !1,
  E = null;
const S = (e) => URL.createObjectURL(new Blob([e], { type: "text/javascript" })),
  O = (e, t = !1) => {
    ((a.textContent = e), a.classList.toggle("fail", t));
  };
function P() {
  ((t.disabled = !L || (A && !$)),
    (n.disabled = !L || A || p),
    (e("transcribe").disabled = e("practice").disabled = e("next").disabled = !(!A && !p)),
    (c.readOnly = A || p),
    t.parentNode.parentNode.classList.toggle("live", !!p),
    (e("action").textContent = $ ? "Cancel" : p ? "Stop" : "Record"),
    t.setAttribute("aria-label", $ ? "Cancel" : p ? "Stop recording" : "Record"),
    (o.hidden = !h || !!p),
    (o.disabled = A),
    (r.readOnly = A),
    (e("clear").disabled = !(!p && !A && (r.value || h))),
    (e("copy").disabled = e("save").disabled = !r.value.trim()));
}
function U() {
  const t = (r.value.trim().match(/\S+/g) || []).length;
  ((e("count").textContent = t ? t + (1 === t ? " word" : " words") : ""), P());
}
function B() {
  const t = (e) =>
      e
        .toLowerCase()
        .replace(/[’]/g, "'")
        .match(/[a-z]+(?:'[a-z]+)*/g) || [],
    n = t(c.value),
    o = t(E || ""),
    a = e("grade");
  if (((a.hidden = !k || !n.length || null === E || !T), a.hidden)) return;
  if (n.length * o.length > 2e7)
    return void (a.textContent = "Choose a shorter passage to compare.");
  let r = Array.from({ length: o.length + 1 }, (e, t) => t);
  for (let e = 0; e < n.length; e++) {
    let t = [e + 1];
    for (let a = 0; a < o.length; a++)
      t.push(Math.min(t[a] + 1, r[a + 1] + 1, r[a] + (n[e] !== o[a])));
    r = t;
  }
  const i = r[o.length];
  a.textContent =
    ((100 * i) / n.length).toFixed(1) +
    "% word error rate · " +
    i +
    (1 === i ? " edit" : " edits") +
    " in " +
    n.length +
    " words";
}
function D(t) {
  ((k = t),
    e("practice").setAttribute("aria-pressed", t),
    e("transcribe").setAttribute("aria-pressed", !t),
    (e("readout").hidden = !t),
    B());
}
function W(t) {
  let n = Math.max(0, Math.floor(10 * t));
  e("time").innerHTML =
    String(Math.floor(n / 600)).padStart(2, "0") +
    ":" +
    ("0" + (Math.floor(n / 10) % 60)).slice(-2) +
    "<i>." +
    (n % 10) +
    "</i>";
}
((e("practice").onclick = () => D(!0)),
  (e("transcribe").onclick = () => D(!1)),
  (c.value = d[0]),
  (c.oninput = () => {
    ((T = !0), B());
  }),
  (e("next").onclick = () => {
    ((c.value = d[++R % d.length]), (E = null), B());
  }),
  (e("about").onclick = () => e("info").showModal()),
  (e("close").onclick = () => e("info").close()),
  (e("credits").ontoggle = async () => {
    if (e("credits").open && !e("license").textContent)
      try {
        e("license").textContent = await new Response(
          (await fetch("license.bin")).body.pipeThrough(new DecompressionStream("gzip")),
        ).text();
      } catch {
        e("license").textContent = "Could not read the local license.";
      }
  }));
let N = [],
  j = [];
function F() {
  if (((N = []), !h)) return;
  let e = Math.max(1, Math.floor(h.length / 1e3)),
    t = 0;
  for (let n = 0; n < h.length; n += e) {
    let o = 0;
    for (let t = n; t < Math.min(n + e, h.length); t++) o = Math.max(o, Math.abs(h[t]));
    (N.push(o), (t = Math.max(t, o)));
  }
  N = N.map((e) => Math.sqrt(e / (t || 1)));
}
function z() {
  cancelAnimationFrame(b);
  const e = i.getContext("2d"),
    t = window.devicePixelRatio || 1,
    n = i.clientWidth,
    o = i.clientHeight;
  if (!n) return;
  ((i.width === Math.round(n * t) && i.height === Math.round(o * t)) ||
    ((i.width = Math.round(n * t)), (i.height = Math.round(o * t))),
    e.setTransform(t, 0, 0, t, 0, 0),
    e.clearRect(0, 0, n, o));
  const a = f ? ((u.currentTime - y) * s) / h.length : 0;
  (f && W(u.currentTime - y), p && W(w / M));
  const r = n < 500 ? 16 : 23,
    l = Math.floor((n - 2 * r) / 5),
    c = (n - 2 * r) / (l || 1);
  e.lineCap = "round";
  for (let t = 0; t <= l; t++) {
    let n = r + c * t,
      i = Math.floor((N.length * t) / (l + 1)),
      s = 0;
    if (p) s = j[j.length - 1 - (l - t)] || 0;
    else for (let e = i; e < Math.ceil((N.length * (t + 1)) / (l + 1)); e++) s = Math.max(s, N[e]);
    let d = s * (o - 30) + 1;
    (e.beginPath(),
      (e.strokeStyle = p ? "#ff826c" : f && t / l < a ? "#ff967f" : h ? "#9dc6e6" : "#555d68"),
      (e.lineWidth = h || p ? 2.6 : 2.3),
      e.moveTo(n, (o - d) / 2),
      e.lineTo(n, (o + d) / 2),
      e.stroke(),
      t % 5 == 0 &&
        ((e.fillStyle = "#343942"),
        e.fillRect(n, 7, 1, t % 20 == 0 ? 7 : 3),
        e.fillRect(n, o - 7, 1, t % 20 == 0 ? -7 : -3)));
  }
  (f || p) && (b = requestAnimationFrame(z));
}
function H() {
  (o.classList.toggle("play", !!f),
    (o.title = f ? "Stop playback" : "Play audio"),
    o.setAttribute("aria-label", o.title),
    W(h ? h.length / s : 0),
    z());
}
async function q() {
  return (
    (u && "closed" !== u.state) || (u = new AudioContext()),
    "suspended" === u.state && (await u.resume()),
    u
  );
}
function G() {
  f && ((f.onended = null), f.stop(), f.disconnect(), (f = null), H());
}
function I(e, t) {
  if (e.length - t <= 40 * s) return e.length;
  let n = 1 / 0,
    o = t + 25 * s;
  for (let a = t + 16 * s; a < t + 30 * s; a += 320) {
    let t = 0;
    for (let n = a - 800; n < a + 800; n += 2) t += e[n] * e[n];
    t < n && ((n = t), (o = a));
  }
  return o;
}
async function V(t, n, o) {
  let a = performance.now(),
    i = r.value.trimEnd(),
    l = "",
    c = 0;
  if (t.length < 1600) throw Error("Record a longer sample.");
  for (let e of t) c = Math.max(c, Math.abs(e));
  if (!(c > 1e-5)) throw Error("No audio detected. Check the input level.");
  (G(),
    (h = t),
    (E = null),
    B(),
    F(),
    H(),
    P(),
    (e("timing").textContent = ""),
    (e("details").textContent = n),
    o &&
      (t = (function (e) {
        let t = 0,
          n = e.length;
        for (; t < n && Math.abs(e[t]) <= 1e-5;) t++;
        for (; n > t && Math.abs(e[n - 1]) <= 1e-5;) n--;
        return n - t < 1600 ? e : e.subarray(t > 2400 ? t : 0, e.length - n > 2400 ? n : e.length);
      })(t)));
  for (let e = 0; e < t.length;) {
    let n = I(t, e);
    O("Transcribing" + (e ? " · " + Math.floor((100 * e) / t.length) + "%" : "") + "…");
    let o = t.slice(e, n);
    ((l = (l + " " + (await v(o, [o.buffer])).text).trim()),
      (r.value = i + (i && l ? "\n" : "") + l),
      U(),
      (r.scrollTop = r.scrollHeight),
      (e = n));
  }
  ((e("timing").textContent = ((performance.now() - a) / 1e3).toFixed(2) + " s processing"),
    (E = l),
    (T = k),
    B(),
    O(l ? "Transcribed" : "No speech detected", !l));
}
async function J(e) {
  if (!A && L) {
    ((A = !0), G(), P());
    try {
      await e();
    } catch (e) {
      (O(e.message || "Unable to process audio.", !0), p || H());
    } finally {
      ((A = !1), P());
    }
  }
}
async function K(e) {
  e &&
    !p &&
    (await J(async () => {
      let t;
      O("Opening audio…");
      try {
        t = await new OfflineAudioContext(1, 1, s).decodeAudioData(await e.arrayBuffer());
      } catch {
        throw Error("Cannot read this file. Try WAV, MP3 or M4A.");
      }
      const n = new Float32Array(t.length);
      for (let e = 0; e < t.numberOfChannels; e++) {
        let o = t.getChannelData(e);
        for (let e = 0; e < n.length; e++) n[e] += o[e] / t.numberOfChannels;
      }
      await V(n, e.name);
    }));
}
(new ResizeObserver(z).observe(i),
  (o.onclick = async () => {
    if (f) return G();
    try {
      const e = await q();
      if (!h || A || p) return;
      const t = e.createBuffer(1, h.length, s);
      (t.copyToChannel(h, 0),
        (f = e.createBufferSource()),
        (f.buffer = t),
        f.connect(e.destination),
        (f.onended = () => {
          (f.disconnect(), (f = null), H());
        }),
        (y = e.currentTime),
        f.start(),
        H());
    } catch (e) {
      O("Playback is unavailable.", !0);
    }
  }),
  (n.onclick = () => e("file").click()),
  (e("file").onchange = (e) => {
    (K(e.target.files[0]), (e.target.value = ""));
  }),
  (window.ondragover = (e) => {
    (e.preventDefault(), A || p || l.classList.add("drop"));
  }),
  (window.ondragleave = (e) => {
    e.relatedTarget || l.classList.remove("drop");
  }),
  (window.ondrop = (e) => {
    (e.preventDefault(), l.classList.remove("drop"), K(e.dataTransfer.files[0]));
  }));
const Q = e("draft");
async function X(e) {
  const t = new AudioBuffer({ length: e, sampleRate: M, numberOfChannels: 1 });
  for (let n = m.length - 1; e > 0; n--) {
    const o = m[n];
    ((e -= o.length), t.copyToChannel(e < 0 ? o.subarray(-e) : o, 0, Math.max(0, e)));
  }
  const n = new OfflineAudioContext(1, Math.ceil((t.length * s) / M), s),
    o = n.createBufferSource();
  return (
    (o.buffer = t),
    o.connect(n.destination),
    o.start(),
    (await n.startRendering()).getChannelData(0).slice()
  );
}
function Y() {
  ((Q.hidden = !0),
    (Q.textContent = ""),
    g && (g.getTracks().forEach((e) => e.stop()), (g = null)),
    p && (p.node.disconnect(), p.mic.disconnect(), (p = null)));
}
function Z(e) {
  if (p) {
    var t;
    (m.push(e),
      (w += e.length),
      (t = p),
      A ||
        t.pending ||
        w - (t.last || 0) < 1.25 * M ||
        ((t.last = w),
        (t.pending = X(Math.min(w, 6 * M))
          .then(async (e) => {
            if (p !== t || A) return;
            const n = await v({ d: e }, [e.buffer]);
            p !== t || A || ((Q.textContent = n.text), (Q.scrollTop = Q.scrollHeight));
          })
          .catch(() => {})
          .finally(() => (t.pending = null)))));
    for (let t = 0; t < e.length; t += 1024) {
      let n = 0;
      for (let o = t; o < Math.min(t + 1024, e.length); o++) n = Math.max(n, Math.abs(e[o]));
      j.push(Math.min(1, Math.sqrt(1.8 * n)));
    }
    j.length > 500 && j.splice(0, j.length - 500);
  }
}
let $;
async function _() {
  let n, o;
  O("Connecting microphone…");
  const a = new Promise((e, t) => {
    $ = () => {
      ((n = !0), t(Error()));
    };
  });
  P();
  try {
    const r = q().catch(() => null),
      i = navigator.mediaDevices
        .getUserMedia({
          audio: {
            channelCount: 1,
            noiseSuppression: !1,
            echoCancellation: !1,
            autoGainControl: !1,
          },
        })
        .then((e) => (n && e.getTracks().forEach((e) => e.stop()), e));
    g = await Promise.race([a, i]);
    const l = new Promise((e, t) => {
        o = setTimeout(() => t(Error()), 12e3);
      }),
      c = (e) => Promise.race([a, l, e]),
      s = await c(r);
    M = s.sampleRate;
    const d = s.createMediaStreamSource(g);
    let h;
    if (s.audioWorklet) {
      if (!s.registered) {
        const e = S(
          "registerProcessor('samples',class extends AudioWorkletProcessor{constructor(){super();this.v=new Float32Array(2048);this.i=0;this.port.onmessage=()=>{this.stopped=true;this.port.postMessage(this.v.slice(0,this.i));this.port.postMessage(0)}}process([ch]){if(this.stopped)return false;if(ch&&ch[0])for(let v of ch[0]){this.v[this.i++]=v;if(this.i===this.v.length){this.port.postMessage(this.v);this.i=0}}return true}})",
        );
        try {
          (await c(s.audioWorklet.addModule(e)), (s.registered = !0));
        } finally {
          URL.revokeObjectURL(e);
        }
      }
      ((h = new AudioWorkletNode(s, "samples", { outputChannelCount: [1] })),
        (h.port.onmessage = (e) => {
          e.data && Z(e.data);
        }));
    } else
      ((h = s.createScriptProcessor(2048, 1, 1)),
        (h.onaudioprocess = (e) => Z(e.inputBuffer.getChannelData(0).slice())));
    ((m = []),
      (w = 0),
      (j = []),
      (p = { node: h, mic: d }),
      d.connect(h),
      h.connect(s.destination));
    const u = g.getAudioTracks()[0];
    if ("ended" === u.readyState) throw Error();
    ((u.onended = () => {
      p && !A && t.click();
    }),
      (Q.hidden = !1),
      O("Recording"),
      (e("details").textContent = "Live preview"),
      z());
  } catch (e) {
    if ((Y(), u?.close().catch(() => {}), (u = null), n)) return void O("Ready to record");
    throw Error(
      "NotAllowedError" === e.name
        ? "Microphone blocked. Allow access in your browser."
        : "No microphone available. Check your input device.",
    );
  } finally {
    (($ = null), clearTimeout(o));
  }
}
async function ee() {
  const { node: t, mic: n } = p;
  (n.disconnect(),
    t.port &&
      (await new Promise((e) => {
        ((t.port.onmessage = (t) => {
          t.data ? Z(t.data) : e();
        }),
          t.port.postMessage(0),
          setTimeout(e, 250));
      })));
  const o = p.pending;
  if (
    (Y(),
    z(),
    P(),
    (e("details").textContent = "Microphone"),
    o && (O("Transcribing…"), await o),
    w < 0.1 * M)
  )
    throw ((m = null), Error("Record a longer sample."));
  const a = await X(w);
  ((m = null), await V(a, "Microphone", 1));
}
((t.onclick = () => ($ ? $() : J(p ? ee : _))),
  window.addEventListener("pagehide", () => {
    ($?.(), Y(), G());
  }),
  (r.oninput = U),
  (e("copy").onclick = async () => {
    try {
      (await navigator.clipboard.writeText(r.value), (e("copied").textContent = "Copied"));
      const t = a.textContent;
      (O("Transcript copied"),
        setTimeout(() => {
          ((e("copied").textContent = "Copy"),
            "Transcript copied" === a.textContent &&
              O("Transcript copied" === t ? "Ready to record" : t));
        }, 1500));
    } catch {
      (r.select(), O("Text selected. Use Copy to finish."));
    }
  }),
  (e("save").onclick = () => {
    const e = document.createElement("a");
    ((e.href = URL.createObjectURL(
      new Blob([r.value + "\n"], { type: "text/plain;charset=utf-8" }),
    )),
      (e.download = "Nano STT.txt"),
      e.click(),
      setTimeout(() => URL.revokeObjectURL(e.href), 2e3));
  }),
  (e("clear").onclick = () => {
    (G(),
      (h = null),
      (E = null),
      (r.value = ""),
      (e("timing").textContent = ""),
      (e("details").textContent = "Or drop an audio file here"),
      O("Ready to record"),
      B(),
      U(),
      F(),
      H());
  }),
  (async () => {
    try {
      const t = S(source);
      ((C = new Worker(t)),
        (v = (e, t = []) =>
          new Promise((n, o) => {
            ((x = o),
              (C.onmessage = ({ data: e }) => (e.error ? o(Error(e.error)) : n(e))),
              (C.onerror = (e) => {
                (e.preventDefault(), o(Error("Recognizer stopped. Reload to try again.")));
              }),
              C.postMessage(e, t));
          })));
      const n = await v(new URL("voice.bin", location.href).href);
      if ((URL.revokeObjectURL(t), !n.ready)) throw Error();
      ((L = !0),
        P(),
        e("about").classList.add("ready"),
        (e("device").textContent = "Ready"),
        O("Ready to record"));
    } catch (t) {
      (O("Could not load the model. Try a current browser.", !0),
        (e("device").textContent = "Unavailable"));
    }
  })());
