"use strict";
const e = (e) => document.getElementById(e),
  t = e("record"),
  n = e("open"),
  o = e("listen"),
  r = e("status"),
  a = e("text"),
  i = e("wave"),
  l = e("deck"),
  s = e("phrase");
const c = 16e3,
  d = [
    "The rain stopped just as the last train left the station.",
    "Please leave the window open until I come back.",
    "The magician kept a silver watch inside his coat.",
    "I put seven cards on the table and asked her to choose one.",
    "At sunrise we followed the river through the forest.",
  ];
let f = false,
  h = false,
  u = 0,
  p = false,
  g = false,
  m,
  w = null,
  y,
  b,
  v,
  C,
  x,
  M,
  k,
  T,
  R,
  A,
  E,
  S;
const url = (s) => URL.createObjectURL(new Blob([s], { type: "text/javascript" }));
const U = (e, t = false) => {
  r.textContent = e;
  r.classList.toggle("fail", t);
};
function P() {
  t.disabled = !p || (g && !Z);
  n.disabled = !p || g || v;
  e("transcribe").disabled = e("practice").disabled = e("next").disabled = !!(g || v);
  s.readOnly = g || v;
  t.parentNode.parentNode.classList.toggle("live", !!v);
  e("action").textContent = Z ? "Cancel" : v ? "Stop" : "Record";
  t.setAttribute("aria-label", Z ? "Cancel" : v ? "Stop recording" : "Record");
  o.hidden = e("wav").hidden = !m || !!v;
  o.disabled = e("wav").disabled = g;
  a.readOnly = g;
  e("clear").disabled = !!(v || g || (!a.value && !m));
  e("copy").disabled = e("save").disabled = !a.value.trim();
}
function O() {
  const t = (a.value.trim().match(/\S+/g) || []).length;
  e("count").textContent = t ? t + (t === 1 ? " word" : " words") : "";
  P();
}
function B() {
  const t = (e) =>
    e
      .toLowerCase()
      .replace(/[’]/g, "'")
      .match(/[a-z]+(?:'[a-z]+)*/g) || [];
  const n = t(s.value),
    o = t(w || "");
  const r = e("grade"),
    a = e("changes"),
    i = e("diff");
  a.hidden = true;
  i.replaceChildren();
  r.textContent = "";
  r.hidden = !f || !n.length || w === null || !h;
  if (r.hidden) return;
  const l = n.length,
    c = o.length;
  if (l * c > 2e7 || l + c > 3e4) {
    r.textContent = "Choose a shorter passage to compare.";
    return;
  }
  const d = new Uint8Array(l * c);
  let u = Uint32Array.from({ length: c + 1 }, (e, t) => t),
    p = new Uint32Array(c + 1);
  for (let e = 0; e < n.length; e++) {
    p[0] = e + 1;
    for (let t = 0; t < c; t++) {
      const r = u[t] + (n[e] !== o[t]),
        a = u[t + 1] + 1,
        i = p[t] + 1;
      const l = (p[t + 1] = Math.min(r, a, i));
      d[e * c + t] = l === r ? 0 : l === a ? 1 : 2;
    }
    [u, p] = [p, u];
  }
  const g = u[c];
  r.textContent =
    ((100 * g) / l).toFixed(1) +
    "% word error rate · " +
    g +
    (g === 1 ? " edit" : " edits") +
    " in " +
    l +
    (l === 1 ? " word" : " words");
  if (!g) return;
  const m = [];
  for (let e = l, t = c; e || t;) {
    const r = !e ? 2 : !t ? 1 : d[(e - 1) * c + t - 1];
    const a = r === 2 ? "" : n[--e],
      i = r === 1 ? "" : o[--t];
    if (a === i) m.push(i + " ");
    else
      for (const [e, t] of [
        ["ins", i],
        ["del", a],
      ])
        if (t) {
          const n = document.createElement(e);
          n.textContent = t;
          m.push(" ", n);
        }
  }
  for (let e = m.length - 1; e >= 0; e--) i.append(m[e]);
  a.hidden = false;
}
function D(t) {
  f = t;
  e("practice").setAttribute("aria-pressed", t);
  e("transcribe").setAttribute("aria-pressed", !t);
  e("readout").hidden = !t;
  B();
}
e("practice").onclick = () => D(true);
e("transcribe").onclick = () => D(false);
s.value = d[0];
s.oninput = () => {
  h = true;
  B();
};
e("next").onclick = () => {
  s.value = d[++u % d.length];
  w = null;
  B();
};
e("about").onclick = () => e("info").showModal();
e("close").onclick = () => e("info").close();
e("credits").ontoggle = async () => {
  if (e("credits").open && !e("license").textContent) {
    try {
      e("license").textContent = await new Response(
        (await fetch("license.bin")).body.pipeThrough(new DecompressionStream("gzip")),
      ).text();
    } catch {
      e("license").textContent = "Could not read the local license.";
    }
  }
};
function W(t) {
  let n = Math.max(0, Math.floor(t * 10)),
    o = (e) => ("0" + e).slice(-2);
  e("time").innerHTML =
    String(Math.floor(n / 600)).padStart(2, "0") +
    ":" +
    o(Math.floor(n / 10) % 60) +
    "<i>." +
    (n % 10) +
    "</i>";
}
let N = [],
  F = [];
function j() {
  N = [];
  if (!m) return;
  let e = Math.max(1, Math.floor(m.length / 1e3)),
    t = 0;
  for (let n = 0; n < m.length; n += e) {
    let o = 0;
    for (let t = n; t < Math.min(n + e, m.length); t++) o = Math.max(o, Math.abs(m[t]));
    N.push(o);
    t = Math.max(t, o);
  }
  N = N.map((e) => Math.sqrt(e / (t || 1)));
}
function z() {
  cancelAnimationFrame(T);
  const e = i.getContext("2d"),
    t = window.devicePixelRatio || 1,
    n = i.clientWidth,
    o = i.clientHeight;
  if (!n) return;
  if (i.width !== Math.round(n * t) || i.height !== Math.round(o * t)) {
    i.width = Math.round(n * t);
    i.height = Math.round(o * t);
  }
  e.setTransform(t, 0, 0, t, 0, 0);
  e.clearRect(0, 0, n, o);
  const r = b ? ((y.currentTime - k) * c) / m.length : 0;
  if (b) W(y.currentTime - k);
  if (v) W(M / S);
  const a = n < 500 ? 16 : 23,
    l = Math.floor((n - 2 * a) / 5),
    s = (n - 2 * a) / (l || 1);
  e.lineCap = "round";
  for (let t = 0; t <= l; t++) {
    let n = a + s * t,
      i = Math.floor((N.length * t) / (l + 1));
    let c = 0;
    if (v) c = F[F.length - 1 - (l - t)] || 0;
    else for (let e = i; e < Math.ceil((N.length * (t + 1)) / (l + 1)); e++) c = Math.max(c, N[e]);
    let d = c * (o - 30) + 1;
    e.beginPath();
    e.strokeStyle = v ? "#ff826c" : b && t / l < r ? "#ff967f" : m ? "#9dc6e6" : "#555d68";
    e.lineWidth = m || v ? 2.6 : 2.3;
    e.moveTo(n, (o - d) / 2);
    e.lineTo(n, (o + d) / 2);
    e.stroke();
    if (t % 5 === 0) {
      e.fillStyle = "#343942";
      e.fillRect(n, 7, 1, t % 20 === 0 ? 7 : 3);
      e.fillRect(n, o - 7, 1, t % 20 === 0 ? -7 : -3);
    }
  }
  if (b || v) T = requestAnimationFrame(z);
}
new ResizeObserver(z).observe(i);
function _() {
  o.classList.toggle("play", !!b);
  o.title = b ? "Stop playback" : "Play audio";
  o.setAttribute("aria-label", o.title);
  W(m ? m.length / c : 0);
  z();
}
async function I() {
  if (!y || y.state === "closed") y = new AudioContext();
  if (y.state === "suspended") await y.resume();
  return y;
}
function q() {
  if (b) {
    b.onended = null;
    b.stop();
    b.disconnect();
    b = null;
    _();
  }
}
o.onclick = async () => {
  if (b) return q();
  try {
    const e = await I();
    if (!m || g || v) return;
    const t = e.createBuffer(1, m.length, c);
    t.copyToChannel(m, 0);
    b = e.createBufferSource();
    b.buffer = t;
    b.connect(e.destination);
    b.onended = () => {
      b.disconnect();
      b = null;
      _();
    };
    k = e.currentTime;
    b.start();
    _();
  } catch (e) {
    U("Playback is unavailable.", true);
  }
};
function H(e, t) {
  if (e.length - t <= c * 32.75) return e.length;
  let n = Infinity,
    o = t + c * 25;
  for (let r = t + c * 16; r < t + c * 30; r += 320) {
    let t = 0;
    for (let n = r - 800; n < r + 800; n += 2) t += e[n] * e[n];
    if (t < n) {
      n = t;
      o = r;
    }
  }
  return o;
}
async function G(t, n) {
  let o = performance.now(),
    r = a.value.trimEnd(),
    i = "",
    l = 0;
  if (t.length < 1600) throw Error("Record a longer sample.");
  for (let e of t) l = Math.max(l, Math.abs(e));
  if (!(l > 1e-5)) throw Error("No audio detected. Check the input level.");
  q();
  m = t;
  w = null;
  B();
  j();
  _();
  P();
  e("timing").textContent = "";
  e("details").textContent = n;
  for (let e = 0; e < t.length;) {
    let n = H(t, e);
    U("Transcribing" + (e ? " · " + Math.floor((100 * e) / t.length) + "%" : "") + "…");
    let o = t.slice(e, n);
    const l = await R(o, [o.buffer]);
    i = (i + " " + l.text).trim();
    a.value = r + (r && i ? "\n" : "") + i;
    O();
    a.scrollTop = a.scrollHeight;
    e = n;
  }
  e("timing").textContent = ((performance.now() - o) / 1e3).toFixed(2) + " s processing";
  w = i;
  h = f;
  B();
  U(i ? "Transcribed" : "No speech detected", !i);
}
async function J(e) {
  if (g || !p) return;
  g = true;
  q();
  P();
  try {
    await e();
  } catch (e) {
    U(e.message || "Unable to process audio.", true);
    if (!v) _();
  } finally {
    g = false;
    P();
  }
}
async function K(e) {
  if (!e || v) return;
  await J(async () => {
    U("Opening audio…");
    let t;
    try {
      t = await new OfflineAudioContext(1, 1, c).decodeAudioData(await e.arrayBuffer());
    } catch {
      throw Error("Cannot read this file. Try WAV, MP3 or M4A.");
    }
    const n = new Float32Array(t.length);
    for (let e = 0; e < t.numberOfChannels; e++) {
      let o = t.getChannelData(e);
      for (let e = 0; e < n.length; e++) n[e] += o[e] / t.numberOfChannels;
    }
    await G(n, e.name);
  });
}
n.onclick = () => e("file").click();
e("file").onchange = (e) => {
  K(e.target.files[0]);
  e.target.value = "";
};
window.ondragover = (e) => {
  e.preventDefault();
  if (!g && !v) l.classList.add("drop");
};
window.ondragleave = (e) => {
  if (!e.relatedTarget) l.classList.remove("drop");
};
window.ondrop = (e) => {
  e.preventDefault();
  l.classList.remove("drop");
  K(e.dataTransfer.files[0]);
};
function Q() {
  if (C) {
    C.getTracks().forEach((e) => e.stop());
    C = null;
  }
  if (v) {
    v.node.disconnect();
    v.mic.disconnect();
    v = null;
  }
  const t = e("draft");
  if (t) {
    t.hidden = true;
    t.textContent = "";
  }
}
async function X(e) {
  const t = new AudioBuffer({ length: e, sampleRate: S, numberOfChannels: 1 });
  for (let n = x.length - 1, o = e; o; n--) {
    const e = x[n].subarray(-o);
    o -= e.length;
    t.copyToChannel(e, 0, o);
  }
  const n = new OfflineAudioContext(1, Math.ceil((e * c) / S), c);
  const o = n.createBufferSource();
  o.buffer = t;
  o.connect(n.destination);
  o.start();
  return (await n.startRendering()).getChannelData(0).slice();
}
function Y(t) {
  if (!v) return;
  x.push(t);
  M += t.length;
  for (let e = 0; e < t.length; e += 1024) {
    let n = 0;
    for (let o = e; o < Math.min(e + 1024, t.length); o++) n = Math.max(n, Math.abs(t[o]));
    F.push(Math.min(1, Math.sqrt(n * 1.8)));
  }
  if (F.length > 500) F.splice(0, F.length - 500);
  const n = v;
  if (!g && !n.pending && M >= n.next && e("draft")) {
    const t = Math.min(M, Math.round(6 * S)),
      o = t < M;
    n.next = M + S * 1.55;
    n.pending = (async () => {
      const r = await X(t);
      if (v !== n || g) return;
      const a = await R([r], [r.buffer]);
      if (v === n && !g && a.text) {
        const t = e("draft");
        t.textContent = (o ? "… " : "") + a.text;
        t.hidden = false;
      }
    })()
      .catch(() => {})
      .finally(() => {
        n.pending = null;
      });
  }
}
let Z;
async function $() {
  U("Connecting microphone…");
  let n = false,
    o;
  const r = new Promise((e, t) => {
    Z = () => {
      n = true;
      t(Error());
    };
  });
  P();
  try {
    const a = I().catch(() => null);
    const i = navigator.mediaDevices
      .getUserMedia({
        audio: {
          channelCount: 1,
          noiseSuppression: false,
          echoCancellation: false,
          autoGainControl: false,
        },
      })
      .then((e) => {
        if (n) e.getTracks().forEach((e) => e.stop());
        return e;
      });
    C = await Promise.race([r, i]);
    const l = new Promise((e, t) => {
      o = setTimeout(() => t(Error()), 12e3);
    });
    const s = await Promise.race([r, l, a]);
    S = s.sampleRate;
    const c = s.createMediaStreamSource(C);
    let d;
    if (s.audioWorklet) {
      if (!s.registered) {
        const e = url(
          "registerProcessor('samples',class extends AudioWorkletProcessor{constructor(){super();this.v=new Float32Array(2048);this.i=0;this.port.onmessage=()=>{this.stopped=true;this.port.postMessage(this.v.slice(0,this.i));this.port.postMessage(0)}}process([ch]){if(this.stopped)return false;if(ch&&ch[0])for(let v of ch[0]){this.v[this.i++]=v;if(this.i===this.v.length){this.port.postMessage(this.v);this.i=0}}return true}})",
        );
        try {
          await Promise.race([r, l, s.audioWorklet.addModule(e)]);
          s.registered = true;
        } finally {
          URL.revokeObjectURL(e);
        }
      }
      d = new AudioWorkletNode(s, "samples", { outputChannelCount: [1] });
      d.port.onmessage = (e) => {
        if (e.data) Y(e.data);
      };
    } else {
      d = s.createScriptProcessor(2048, 1, 1);
      d.onaudioprocess = (e) => Y(e.inputBuffer.getChannelData(0).slice());
    }
    x = [];
    M = 0;
    F = [];
    v = { node: d, mic: c, next: S * 1.25 };
    c.connect(d);
    d.connect(s.destination);
    const f = C.getAudioTracks()[0];
    if (f.readyState === "ended") throw Error();
    f.onended = () => {
      if (v && !g) t.click();
    };
    U("Recording");
    e("details").textContent = "Microphone";
    z();
  } catch (e) {
    Q();
    y?.close().catch(() => {});
    y = null;
    if (n) {
      U("Ready to record");
      return;
    }
    throw Error(
      e.name === "NotAllowedError"
        ? "Microphone blocked. Allow access in your browser."
        : "No microphone available. Check your input device.",
    );
  } finally {
    Z = null;
    clearTimeout(o);
  }
}
async function ee() {
  const { node: e, mic: t, pending: n } = v;
  t.disconnect();
  if (e.port)
    await new Promise((t) => {
      e.port.onmessage = (e) => {
        if (e.data) Y(e.data);
        else t();
      };
      e.port.postMessage(0);
      setTimeout(t, 250);
    });
  Q();
  z();
  P();
  if (M < S * 0.1) {
    x = null;
    throw Error("Record a longer sample.");
  }
  U("Transcribing…");
  const o = X(M);
  x = null;
  await G((await Promise.all([o, n]))[0], "Microphone");
}
t.onclick = () => (Z ? Z() : J(v ? ee : $));
window.addEventListener("pagehide", () => {
  Z?.();
  Q();
  q();
});
a.oninput = O;
e("copy").onclick = async () => {
  try {
    await navigator.clipboard.writeText(a.value);
    e("copied").textContent = "Copied";
    const t = r.textContent;
    U("Transcript copied");
    setTimeout(() => {
      e("copied").textContent = "Copy";
      if (r.textContent === "Transcript copied")
        U(t === "Transcript copied" ? "Ready to record" : t);
    }, 1500);
  } catch {
    a.select();
    U("Text selected. Use Copy to finish.");
  }
};
function te(e, t) {
  const n = document.createElement("a");
  n.href = URL.createObjectURL(t);
  n.download = e;
  n.click();
  setTimeout(() => URL.revokeObjectURL(n.href), 2e3);
}
e("save").onclick = () =>
  te("Nano STT.txt", new Blob([a.value + "\n"], { type: "text/plain;charset=utf-8" }));
e("wav").onclick = () => {
  if (!m) return;
  const e = m.byteLength;
  const t = new Uint32Array([
    1179011410,
    e + 48,
    1163280727,
    544501094,
    16,
    65539,
    c,
    4 * c,
    2097156,
    1952670054,
    4,
    m.length,
    1635017060,
    e,
  ]);
  te("Nano STT.wav", new Blob([t, m], { type: "audio/wav" }));
};
e("clear").onclick = () => {
  q();
  m = null;
  w = null;
  a.value = "";
  e("timing").textContent = "";
  e("details").textContent = "Or drop an audio file here";
  U("Ready to record");
  B();
  O();
  j();
  _();
};
(async () => {
  try {
    const t = url(source);
    A = new Worker(t);
    R = (e, t = []) =>
      new Promise((n, o) => {
        E = o;
        A.onmessage = ({ data: e }) => (e.error ? o(Error(e.error)) : n(e));
        A.onerror = (e) => {
          e.preventDefault();
          o(Error("Recognizer stopped. Reload to try again."));
        };
        A.postMessage(e, t);
      });
    const n = await R(new URL("voice.bin", location.href).href);
    URL.revokeObjectURL(t);
    if (!n.ready) throw Error();
    p = true;
    P();
    e("about").classList.add("ready");
    e("device").textContent = "Ready";
    U("Ready to record");
  } catch (t) {
    U("Could not load the model. Try a current browser.", true);
    e("device").textContent = "Unavailable";
  }
})();
