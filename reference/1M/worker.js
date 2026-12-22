"use strict";
function t(t, e) {
  let r = 0,
    n = 0,
    o = () => t[r++],
    l = new Uint8Array(4096);
  for (let t = 0; t < 4; t++) n = n * 256 + o();
  let a = e.map((t) => {
    let e = o(),
      r = [0];
    for (let t = 0; t < e; t++) r.push(r[t] + o() + 256 * o());
    r.push(4096);
    return r;
  });
  let f = e.map((t, e) => {
    let r = a[e],
      f = new Uint8Array(t);
    for (let t = 1; t < r.length; t++) l.fill(t - 1, r[t - 1], r[t]);
    for (let e = 0; e < t; e++) {
      let t = n & 4095,
        a = (f[e] = l[t]);
      n = (n >>> 12) * (r[a + 1] - r[a]) + t - r[a];
      while (n < 8388608) n = n * 256 + o();
    }
    return f;
  });
  if (n !== 8388608 || r !== t.length) throw Error("Invalid rANS payload");
  return f;
}
function e(t) {
  const e = Math.floor(t.length / 160),
    r = new Float64Array(e);
  if (e <= 95) return t;
  let n = 0,
    o = e,
    l = 0,
    a = 0;
  for (let o = 0; o < e; o++) {
    let e = 0;
    for (let r = o * 160; r < o * 160 + 160; r++) e += t[r] * t[r];
    r[o] = e / 160;
    n = Math.max(n, r[o]);
  }
  const f = Math.min(0.004 * n, Math.max(5e-4 * n, 3 * r.slice().sort()[Math.floor(e / 10)]));
  for (let t = 0; t < e; t++)
    if (r[t] >= f) {
      o = Math.min(o, t);
      l = t;
      a++;
    }
  l = e - l - 1;
  return a < 6
    ? t
    : t.subarray(o > 95 ? 160 * (o - 35) : 0, t.length - (l > 95 ? 160 * (l - 35) : 0));
}
function r(t, e) {
  if (!Array.isArray(e) || (!e[3] && !e[4])) return t;
  const r = new Float32Array(t.length),
    n = Math.fround;
  const o = Math.log1p(20 / 700),
    l = (Math.log1p(8e3 / 700) - o) / 81;
  const a = 1 + e[3] * 0.001,
    f = n(1 + e[4] * 0.001);
  for (let e = 0; e < 80; e++) {
    const i = Math.expm1(o + l * (e + 1));
    const s = Math.min(79, Math.max(0, (Math.log1p(i * a) - o - l) / l));
    const c = Math.floor(s),
      h = Math.min(79, c + 1),
      u = n(s - c),
      g = n(1 - u);
    for (let o = 0; o < t.length; o += 80) r[e + o] = f * n(n(t[o + c] * g) + n(t[o + h] * u));
  }
  return r;
}
function n(t) {
  const e = new Float32Array(lib.memory.buffer, lib.audio_at(0), 1816208);
  let r = 0;
  function n(n) {
    e.set(t[n + ".weight"], r);
    r += t[n + ".weight"].length;
    if (n === "head") r += 15 * 128;
    e.set(t[n + ".bias"], r);
    r += t[n + ".bias"].length;
    if (n === "head") r += 15;
  }
  n("stem_proj");
  for (let e = 0; e < 4; e++)
    for (let r = 0; r < 2; r++) {
      let o = "blocks." + e + ".",
        l = "second." + e + ".",
        a = o + "norms." + r + ".";
      const f = (e) => n((r && t[l + e + ".weight"] ? l : o) + e);
      n(a + "0");
      f("attn.qkv");
      f("attn.out");
      n(a + "1");
      f("pw1");
      f("dw");
      n(a + "2");
      f("pw2");
      n(a + "3");
      f("fc1");
      f("fc2");
    }
  n("final_ln");
  n("head");
  if (r !== e.length || lib.listen(0) !== r) throw Error("Wrong speech model");
}
function o(t, e) {
  if (e > 1024) throw Error("Audio segment too long");
  new Float32Array(lib.memory.buffer, lib.audio_at(1), t.length).set(t);
  if (lib.listen(e) !== 1816208) throw Error("Failed to encode audio");
  return new Float32Array(lib.memory.buffer, lib.audio_at(2), e * 257).slice();
}
function l(t, e, views, n) {
  "use strict";
  n = n || 160;
  if (t.length < 257) return "";
  const l = (t) => new Float32Array(t),
    a = 1 + Math.floor(t.length / n),
    f = Math.ceil(a / 4),
    i = (t) => e[t + ".weight"],
    s = (t) => e[t + ".bias"];
  function c(t, e, r, n, o) {
    let a = i(e),
      f = s(e),
      c = Math.ceil(r / 2),
      h = n / 2,
      u = l(16 * c * h);
    for (let e = 0; e < c; e++)
      for (let l = 0; l < 16; l++)
        for (let i = 0; i < h; i++) {
          let s = f[l];
          for (let f = 0; f < 3; f++) {
            let c = 2 * e - 1 + f;
            if (c < 0 || c >= r) continue;
            let h = (o ? c : 16 * c + l) * n + 2 * i,
              u = 9 * l + 3 * f;
            (i && (s += t[h - 1] * a[u]), (s += t[h] * a[u + 1] + t[h + 1] * a[u + 2]));
          }
          u[(16 * e + l) * h + i] = o ? Math.max(s, 0) : s;
        }
    return u;
  }
  const h = (function () {
    let e = l(400),
      r = new Uint16Array(512),
      o = l(256),
      f = l(256);
    for (let t = 0; t < 400; t++) e[t] = 0.5 - 0.5 * Math.cos((t * Math.PI) / 200);
    for (let t = 0; t < 512; t++) r[t] = (r[t >> 1] >> 1) | ((1 & t) << 8);
    for (let t = 0; t < 256; t++)
      ((o[t] = Math.cos((Math.PI * t) / 256)), (f[t] = -Math.sin((Math.PI * t) / 256)));
    let i = (t) => 0.032 * (720 * Math.pow(8700 / 720, t / 81) - 700),
      s = [];
    for (let t = 0; t < 80; t++) {
      let e = i(t),
        r = i(t + 1),
        n = i(t + 2),
        o = [];
      for (let t = Math.ceil(e); t < n; t++)
        o.push(t, Math.min((t - e) / (r - e), (n - t) / (n - r)));
      s.push(o.length ? o : [Math.round(r), 1]);
    }
    let c = l(512),
      h = l(512),
      u = l(80 * a);
    for (let l = 0; l < a; l++) {
      (c.fill(0), h.fill(0));
      for (let o = 0; o < 400; o++) {
        let a = Math.abs(n * l - 200 + o);
        c[r[o + 56]] = e[o] * t[a < t.length ? a : 2 * t.length - 2 - a];
      }
      for (let t = 1; t < 512; t *= 2)
        for (let e = 0; e < 512; e += 2 * t)
          for (let r = e, n = 0; r < e + t; r++, n += 256 / t) {
            let e = r + t,
              l = c[e] * o[n] - h[e] * f[n],
              a = c[e] * f[n] + h[e] * o[n];
            ((c[e] = c[r] - l), (h[e] = h[r] - a), (c[r] += l), (h[r] += a));
          }
      for (let t = 0; t <= 256; t++) c[t] = c[t] * c[t] + h[t] * h[t];
      for (let t = 0; t < 80; t++) {
        let e = s[t],
          r = 1e-10;
        for (let t = 0; t < e.length; t += 2) r += e[t + 1] * c[e[t]];
        u[80 * l + t] = Math.log(r);
      }
    }
    for (let t = 0; t < 80; t++) {
      let e = 0,
        r = 0;
      for (let r = t; r < u.length; r += 80) e += u[r];
      e /= a;
      for (let n = t; n < u.length; n += 80) r += (u[n] - e) ** 2;
      r = 1 / Math.max(1.4, Math.sqrt(r / (a - 1)) + 1e-5);
      for (let n = t; n < u.length; n += 80) u[n] = (u[n] - e) * r;
    }
    return u;
  })();
  function u(t) {
    const e = r(h, t);
    let n = e;
    if (Array.isArray(t)) t = t[0];
    if (t) {
      n = l(h.length);
      for (let r = 0; r < a; r++) {
        let o = 80 * Math.max(0, r - t);
        n.set(e.subarray(o, o + 80), 80 * r);
      }
    }
    let u = (function (t) {
      let e = c(t, "conv1", a, 80, !0),
        r = c(e, "conv_dw", Math.ceil(a / 2), 40, !1),
        n = i("conv_pw"),
        h = s("conv_pw"),
        u = l(320 * f);
      for (let t = 0; t < u.length; t += 320)
        for (let e = 0; e < 16; e++)
          for (let o = 0; o < 20; o++) {
            let l = h[e];
            for (let a = 0; a < 16; a++) l += n[16 * e + a] * r[t + 20 * a + o];
            u[t + 20 * e + o] = Math.max(0, l);
          }
      return o(u, f);
    })(n);
    return u;
  }
  return views.map(u);
}
function a(t, e, r) {
  const n = new Float32Array(t).copyWithin(80, 0).fill(0, 0, 80);
  const o = l(t, e, r.slice(0, 4));
  let a = 0,
    f = 0;
  for (let t of o) {
    let e = 0,
      r = 0;
    for (let n = 0; n < t.length; n += 257) {
      let o = 0;
      for (let e = 1; e < 257; e++) if (t[n + e] > t[n + o]) o = e;
      if (o && o !== e) {
        a++;
        r = 0;
      } else r++;
      if (r <= 8) f++;
      e = o;
    }
  }
  if (25 * a > 7 * f) return o.concat(l(n, e, [0, 2], 128), l(n, e, [1, 3], 144));
  let i = 80 + (80 * 0.254 * (4 * (o[0].length / 257))) / Math.max(1, a),
    s = Math.round(i);
  const c = Math.min(170, Math.max(150, s - (s % 2 && s - i === 0.5 ? 1 : 0)));
  return o.concat(l(n, e, [0, 2], c - 6), l(n, e, [1, 3], c + 6));
}
const f = new TextDecoder(),
  i = Float32Array,
  s = Uint8Array;
const c = (t) => new DataView(t.buffer, t.byteOffset, t.length);
const h = async (t) =>
  new s(
    await new Response(
      new Response(t).body.pipeThrough(new DecompressionStream("gzip")),
    ).arrayBuffer(),
  );
async function u(t) {
  const e = 4 + c(t).getUint32(0, true);
  const r = await h(t.subarray(4, e)),
    n = r.indexOf(10);
  return [JSON.parse(f.decode(r.subarray(0, n))), c(r.subarray(n + 1)), t.subarray(e)];
}
async function g(e) {
  const [[vocab, r, n, [o, l, a, f]], s, c] = await u(e);
  const h = t(c.subarray(0, a), f),
    g = f.map(() => 0);
  const m = t(c.subarray(a), n),
    w = m.map(() => 0);
  let y = 0,
    M = {};
  for (const [t, e, n, a] of r) {
    const r = (M[t] = new i(e)),
      f = s.getFloat32(y, true),
      c = s.getFloat32(y + 4, true),
      u = s.getUint16(y + 8, true),
      p = n || e;
    y += 10;
    for (let t = 0, i = 0; t < p; t++) {
      const M = l * t;
      let p = (s.getUint32(y + (M >> 3), true) >> (M & 7)) & ((1 << l) - 1);
      p |= h[a][g[a]++] << l;
      p = (u + ((p >> 1) ^ -(p & 1))) & ((1 << o) - 1);
      const d = Math.fround(c + f * p);
      if (!n) r[i++] = d;
      else {
        const t = 1 + m[0][w[0]++];
        for (let o = 0; o < e / n; o++) r[i++] = d * (m[t][w[t]++] - 30);
      }
    }
    y += Math.ceil((p * l) / 8);
  }
  if (
    y + 3 !== s.byteLength ||
    m.some((t, e) => t.length !== w[e]) ||
    h.some((t, e) => t.length !== g[e])
  )
    throw Error("Invalid speech weights");
  return { W: M, vocab };
}
async function m(e) {
  const [{ layout: r, sizes: n, mapping: o }, l, a] = await u(e);
  const f = t(a, n),
    s = f.map(() => 0),
    c = f[0];
  const h = new i(r.reduce((t, [e]) => t + e, 0));
  let g = 0,
    m = 0,
    w = 0;
  for (let [t, e, n] of r) {
    if (e === -2) {
      const e = l.getFloat32(g, true);
      g += 4;
      for (let r = 0; r < t; r++) h[m++] = e * l.getInt8(g++);
    } else {
      const e = l.getFloat32(g, true);
      g += 4;
      for (let r = 0; r < t; r += n) {
        const t = 1 + c[w++];
        for (let r = 0; r < n; r++) {
          const r = f[t][s[t]++];
          h[m++] = e * (r & 1 ? -((r + 1) >> 1) : r >> 1);
        }
      }
    }
  }
  if (
    m !== h.length ||
    g !== l.byteLength ||
    w !== c.length ||
    f.some((t, e) => e && t.length !== s[e])
  )
    throw Error("Invalid language weights");
  let y = 0;
  const M = r.map(([t]) => h.subarray(y, (y += t)));
  const p = o.map((t) => {
    if (typeof t === "number") return M[t];
    const e = M[t[0]],
      r = M[t[1]],
      n = e.length / r.length;
    return e.map((t, e) => t * r[Math.floor(e / n)]);
  });
  const d = new i(p.reduce((t, e) => t + e.length, 0));
  y = 0;
  for (let t of p) {
    d.set(t, y);
    y += t.length;
  }
  return d;
}
let net, vocab, views, lib;
async function w(t) {
  let e = new s(t),
    r = 0;
  function o() {
    let t = c(e).getUint32(r, true);
    r += 4;
    return e.subarray(r, (r += t));
  }
  const l = JSON.parse(f.decode(o()));
  const a = o(),
    u = o(),
    w = o(),
    y = o(),
    M = await h(o());
  if (r !== e.length) throw Error("Incomplete model");
  const [{ instance: p }, d, b] = await Promise.all([
    WebAssembly.instantiate(M, { env: Math }),
    m(w),
    g(a),
  ]);
  lib = p.exports;
  views = l.views;
  const A = b;
  if (u.length) throw Error();
  net = A.W;
  vocab = A.vocab;
  n(net);
  const x = lib.memory.buffer,
    E = lib.memory_at;
  new i(x, E(0), d.length).set(d);
  const v = new TextEncoder();
  vocab.forEach((t, e) => new s(x, E(1) + 16 * e, 15).set(v.encode(t)));
  if (y.length !== lib.filter_bytes()) throw Error("Invalid word list");
  new s(x, E(2), y.length).set(y);
  new i(x, E(4), 24).set(l.config);
  if (!lib.initialize(d.length)) throw Error("Wrong language model");
}
const y = 24;
function M(t) {
  const e = Math.max(...t.map((t) => t.length)) / 257,
    r = t.length;
  if (e > 1024 || r > 8) throw Error("Audio segment too long");
  const n = new i(lib.memory.buffer, lib.memory_at(3), e * 2 * y * r);
  let o = 0;
  for (let r of t)
    for (let t = 0; t < e * 257; t += 257, o += 2 * y) {
      if (t >= r.length) {
        for (let t = 0; t < y; t++) {
          n[o + t] = t;
          n[o + y + t] = t ? -1e3 : 0;
        }
        continue;
      }
      for (let e = 0; e < 257; e++) {
        if (e >= y && r[t + e] <= r[t + n[o + y - 1]]) continue;
        let l = Math.min(e, y - 1);
        while (l && r[t + e] > r[t + n[o + l - 1]]) {
          n[o + l] = n[o + l - 1];
          l--;
        }
        n[o + l] = e;
      }
      for (let e = 0; e < y; e++) n[o + y + e] = r[t + n[o + e]] - r[t + n[o]];
    }
  const l = lib.decode(e, r);
  if (l < 0) throw Error("Decoder failed");
  return Array.from(new Uint16Array(lib.memory.buffer, lib.memory_at(5), l), (t) => vocab[t])
    .join("")
    .trim();
}
function p(t, e, r) {
  let n = 0,
    o = 0,
    l = 0;
  for (let r = e; r < t.length - e; r++) {
    const a = t[r],
      f = t[r - e] + t[r + e];
    n += a * a;
    o += a * f;
    l += f * f;
  }
  return n > 0 && l - (o * o) / n < r * n;
}
function d(t, r) {
  if (t.length < 257) return "";
  if (t.length >= 5120) {
    let e = Infinity,
      r = 0;
    for (let n = 0; n + 640 <= t.length; n += 640) {
      let o = 0;
      for (let e = n; e < n + 640; e++) o += t[e] * t[e];
      e = Math.min(e, o);
      r = Math.max(r, o);
      if (r > 2 * e) break;
    }
    if (r <= 2 * e) return "";
    if (p(t, 7, 0.06) && p(t, 23, 0.1)) return "";
  }
  return M(r ? l(e(t), net, views.slice(0, 2)) : a(e(t), net, views));
}
self.onmessage = async ({ data: t }) => {
  try {
    const e = performance.now();
    if (typeof t === "string") {
      const r = await fetch(t);
      if (!r.ok) throw Error("Missing model");
      await w(await r.arrayBuffer());
      postMessage({ ready: true, ms: performance.now() - e });
    } else {
      const r = Array.isArray(t);
      new i(lib.memory.buffer, lib.memory_at(4), 1)[0] = r ? 24 : 224;
      const n = d(r ? t[0] : t, r);
      postMessage({ text: n, ms: performance.now() - e });
    }
  } catch (t) {
    postMessage({ error: t.message || "Speech recognition failed" });
  }
};
