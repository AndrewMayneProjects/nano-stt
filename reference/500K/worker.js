function t(t) {
  let e = 0;
  for (let r = 0; r + 640 <= t.length; r += 640) {
    let n = 0,
      o = 0;
    for (let e = r + 112; e < r + 640; e += 5) ((n += t[e] * t[e]), (o += t[e]));
    n = 0.05 * (n - (o * o) / 106);
    for (let o = 32; o <= 112; o++) {
      let l = 0;
      for (let e = r + 112; e < r + 640 && l < n; e += 5) {
        let r = t[e] - t[e - o];
        l += r * r;
      }
      if (l < n) {
        e++;
        break;
      }
    }
  }
  return 1 - (640 * e) / t.length;
}
function e(t, e, r) {
  let n = 0,
    o = 0,
    l = 0;
  for (let r = e; r < t.length - e; r++) {
    const a = t[r],
      f = t[r - e] + t[r + e];
    ((n += a * a), (o += a * f), (l += f * f));
  }
  return n > 0 && l - (o * o) / n < r * n;
}
function r(t, e) {
  let r = 0,
    n = 0,
    o = () => t[r++],
    l = new Uint8Array(4096);
  for (let t = 0; t < 4; t++) n = 256 * n + o();
  let a = e.map((t) => {
      let e = o(),
        r = [0];
      for (let t = 0; t < e; t++) r.push(r[t] + o() + 256 * o());
      return (r.push(4096), r);
    }),
    f = e.map((t, e) => {
      let r = a[e],
        f = new Uint8Array(t);
      for (let t = 1; t < r.length; t++) l.fill(t - 1, r[t - 1], r[t]);
      for (let e = 0; e < t; e++) {
        let t = 4095 & n,
          a = (f[e] = l[t]);
        for (n = (n >>> 12) * (r[a + 1] - r[a]) + t - r[a]; n < 8388608;) n = 256 * n + o();
      }
      return f;
    });
  if (8388608 !== n || r !== t.length) throw Error("Invalid rANS payload");
  return f;
}
function n(t) {
  let e = new Float32Array(lib.memory.buffer, lib.audio_at(0), 1816208),
    r = 0;
  for (let n of "d($#)0%*1+&',$#-0%.1/&'7328?49@:56;32<?4=@>56FBAGNCHOIDEJBAKNCLOMDEUQPV]RW^XSTYQPZ]R[^\\STbc") {
    let o = 2 * (n.charCodeAt(0) - 35);
    (e.set(t[o + 1], r),
      (r += t[o + 1].length + (128 === o ? 1920 : 0)),
      e.set(t[o], r),
      (r += t[o].length + (128 === o ? 15 : 0)));
  }
  if (r !== e.length || lib.listen(0) !== r) throw Error("Wrong speech model");
}
function o(t, e) {
  if (e > 1024) throw Error("Audio segment too long");
  if (
    (new Float32Array(lib.memory.buffer, lib.audio_at(1), t.length).set(t),
    1816208 !== lib.listen(e))
  )
    throw Error("Failed to encode audio");
  return new Float32Array(lib.memory.buffer, lib.audio_at(2), 257 * e).slice();
}
function l(t, e, views, r) {
  "use strict";
  if (((r = r || 160), t.length < 257)) return "";
  const n = (t) => new Float32Array(t),
    l = 1 + Math.floor(t.length / r),
    a = Math.ceil(l / 4),
    f = (t) => e[t + 1],
    i = (t) => e[t];
  function s(t, e, r, o, l) {
    let a = f(e),
      s = i(e),
      h = Math.ceil(r / 2),
      g = o / 2,
      c = n(16 * h * g);
    for (let e = 0; e < h; e++)
      for (let n = 0; n < 16; n++)
        for (let f = 0; f < g; f++) {
          let i = s[n];
          for (let s = 0; s < 3; s++) {
            let h = 2 * e - 1 + s;
            if (h < 0 || h >= r) continue;
            let g = (l ? h : 16 * h + n) * o + 2 * f,
              c = 9 * n + 3 * s;
            (f && (i += t[g - 1] * a[c]), (i += t[g] * a[c + 1] + t[g + 1] * a[c + 2]));
          }
          c[(16 * e + n) * g + f] = l ? Math.max(i, 0) : i;
        }
    return c;
  }
  const h = (function () {
    let e = n(400),
      o = new Uint16Array(512),
      a = n(256),
      f = n(256);
    for (let t = 0; t < 400; t++) e[t] = 0.5 - 0.5 * Math.cos((t * Math.PI) / 200);
    for (let t = 0; t < 512; t++) o[t] = (o[t >> 1] >> 1) | ((1 & t) << 8);
    for (let t = 0; t < 256; t++)
      ((a[t] = Math.cos((Math.PI * t) / 256)), (f[t] = -Math.sin((Math.PI * t) / 256)));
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
    let h = n(512),
      g = n(512),
      c = n(80 * l);
    for (let n = 0; n < l; n++) {
      (h.fill(0), g.fill(0));
      for (let l = 0; l < 400; l++) {
        let a = Math.abs(r * n - 200 + l);
        h[o[l + 56]] = e[l] * t[a < t.length ? a : 2 * t.length - 2 - a];
      }
      for (let t = 1; t < 512; t *= 2)
        for (let e = 0; e < 512; e += 2 * t)
          for (let r = e, n = 0; r < e + t; r++, n += 256 / t) {
            let e = r + t,
              o = h[e] * a[n] - g[e] * f[n],
              l = h[e] * f[n] + g[e] * a[n];
            ((h[e] = h[r] - o), (g[e] = g[r] - l), (h[r] += o), (g[r] += l));
          }
      for (let t = 0; t <= 256; t++) h[t] = h[t] * h[t] + g[t] * g[t];
      for (let t = 0; t < 80; t++) {
        let e = s[t],
          r = 1e-10;
        for (let t = 0; t < e.length; t += 2) r += e[t + 1] * h[e[t]];
        c[80 * n + t] = Math.log(r);
      }
    }
    let u = [],
      m = [],
      w = 0;
    for (let t = 0; t < 80; t++) {
      let e = 0,
        r = 0;
      for (let r = t; r < c.length; r += 80) e += c[r];
      e /= l;
      for (let n = t; n < c.length; n += 80) r += (c[n] - e) ** 2;
      ((m[t] = e), (u[t] = Math.sqrt(r / (l - 1)) + 1e-5), (w += u[t]));
    }
    for (let t = 0; t < c.length; t++) {
      let e = t % 80;
      c[t] = (c[t] - m[e]) / (0.75 * u[e] + w / 320);
    }
    return c;
  })();
  return views.map(function (t) {
    let e = h;
    if (t) {
      e = n(h.length);
      for (let r = 0; r < l; r++) {
        let n = 80 * Math.max(0, r - t);
        e.set(h.subarray(n, n + 80), 80 * r);
      }
    }
    let r = (function (t) {
      let e = s(t, 120, l, 80, !0),
        r = s(e, 122, Math.ceil(l / 2), 40, !1),
        h = f(124),
        g = i(124),
        c = n(320 * a);
      for (let t = 0; t < c.length; t += 320)
        for (let e = 0; e < 16; e++)
          for (let n = 0; n < 20; n++) {
            let o = g[e];
            for (let l = 0; l < 16; l++) o += h[16 * e + l] * r[t + 20 * l + n];
            c[t + 20 * e + n] = Math.max(0, o);
          }
      return o(c, a);
    })(e);
    return r;
  });
}
function a(t, e, r) {
  let n = new i(t.length);
  n.set(t.subarray(0, -80), 80);
  let o = l(t, e, r.slice(0, 4)),
    a = 0,
    f = 0;
  for (let t of o) {
    let e = 0,
      r = 0;
    for (let n = 0; n < t.length; n += 257) {
      let o = 0;
      for (let e = 1; e < 257; e++) t[n + e] > t[n + o] && (o = e);
      (o && o != e ? (a++, (r = 0)) : r++, r <= 8 && f++, (e = o));
    }
  }
  let s = 100 * a > 28 * f ? [128, 144] : [148, 172];
  t.length >= 4096 * s[0] && (s = [160, 172]);
  let h = (t) => l(n, e, [r[t][0], r[t + 1][0]], s[4 == t ? 0 : 1]),
    g = o.concat(h(4), h(6)),
    c = g[4].length;
  return g.map((t) => {
    if (t.length == c) return t;
    let e = new i(c).fill(-1e3);
    e.set(t);
    for (let r = t.length; r < c; r += 257) e[r] = 0;
    return e;
  });
}
const f = new TextDecoder(),
  i = Float32Array,
  s = Uint8Array,
  h = (t) => new DataView(t.buffer, t.byteOffset, t.length),
  g = async (t) =>
    new s(
      await new Response(
        new Response(t).body.pipeThrough(new DecompressionStream("gzip")),
      ).arrayBuffer(),
    );
async function c(t) {
  const e = 4 + h(t).getUint32(0, !0),
    r = await g(t.subarray(4, e)),
    n = r.indexOf(10);
  return [JSON.parse(f.decode(r.subarray(0, n))), h(r.subarray(n + 1)), t.subarray(e)];
}
async function u(t) {
  const [[vocab, e, n], o, l] = await c(t),
    a = n.bits,
    f = r(l, n.sizes || n),
    s = f.map(() => 0),
    h = (t) => f[t][s[t]++];
  let g = 0,
    u = [];
  for (const [t, r] of e) {
    const e = (u[u.length] = new i(t)),
      n = o.getFloat32(g, !0);
    g += 4;
    const l = a ? o.getUint8(g++) : 0,
      c = a ? o.getUint8(g++) : 0,
      m = a ? () => (l + (h(c) << a) + h(f.length - 1)) & 255 : () => o.getUint8(g++);
    if (r) {
      for (let o = 0, l = 0; o < r; o++) {
        const o = 2 + h(0),
          a = Math.fround(n * 2 ** ((m() - 255) / 48));
        for (let n = 0; n < t / r; n++) e[l++] = a * (h(o + f[1][s[1] + n]) - 15);
      }
      s[1] += t / r;
    } else
      for (let r = 0; r < t; r++) {
        const t = (m() << 24) >> 24;
        e[r] = Math.fround(t * Math.sqrt(Math.abs(t))) * n;
      }
  }
  if (g !== o.byteLength || f.some((t, e) => t.length !== s[e]))
    throw Error("Invalid speech weights");
  return { W: u, vocab };
}
async function m(t) {
  const [{ layout: e, sizes: n, mapping: o, stride: l }, a, f] = await c(t),
    [h, ...g] = r(f, n),
    u = new s(l * h.length),
    m = g.map(() => 0);
  let w = 0;
  for (const t of h) {
    const e = g[t];
    for (let r = 0; r < l; ++r) {
      let r = e[m[t]++];
      u[w++] = 63 + ((r >> 1) ^ -(1 & r));
    }
  }
  if (g.some((t, e) => m[e] !== t.length)) throw Error("Missing language weights");
  const y = new i(e.reduce((t, [e]) => t + e, 0));
  let d = 0,
    p = 0,
    M = 0;
  for (let [t, r] of e)
    if (-2 === r) {
      const e = a.getFloat32(d, !0),
        r = a.getFloat32(d + 4, !0);
      d += 8;
      for (let n = 0; n < t; n++) y[p++] = e + r * a.getUint8(d++);
    } else if (-1 === r) {
      let e = a.getFloat32(d, !0);
      d += 4;
      for (let r = 0; r < t; r++, d += 2) y[p++] = e * a.getInt16(d, !0);
    } else if (r)
      for (let e = 0; e < r; e++, d += 4) {
        const e = a.getFloat32(d, !0);
        for (let n = 0; n < t / r; n++) y[p++] = e * (u[M++] - 63);
      }
    else for (let e = 0; e < t; e++, d += 4) y[p++] = a.getFloat32(d, !0);
  if (p !== y.length || d !== a.byteLength || M !== u.length)
    throw Error("Invalid language weights");
  if (!o) return y;
  let b = 0;
  const A = e.map(([t]) => y.subarray(b, (b += t))),
    E = o.map((t) => {
      if ("number" == typeof t) return A[t];
      const e = A[t[0]],
        r = A[t[1]],
        n = e.length / r.length;
      return e.map((t, e) => t * r[Math.floor(e / n)]);
    }),
    U = new i(E.reduce((t, e) => t + e.length, 0));
  b = 0;
  for (let t of E) (U.set(t, b), (b += t.length));
  return U;
}
let net, vocab, views, lib;
async function w(t) {
  let e = new s(t),
    r = 0;
  function o() {
    let t = h(e).getUint32(r, !0);
    return ((r += 4), e.subarray(r, (r += t)));
  }
  const l = JSON.parse(f.decode(o())),
    a = o(),
    c = o(),
    w = o(),
    y = o(),
    d = await g(o());
  if (r !== e.length) throw Error("Incomplete model");
  const [{ instance: p }, M, b] = await Promise.all([
    WebAssembly.instantiate(d, { env: Math }),
    m(w),
    u(a),
  ]);
  ((lib = p.exports), (views = l.views));
  const A = l.config[19],
    E = b;
  ((net = E.W), (vocab = E.vocab), n(net));
  const U = lib.memory.buffer,
    F = lib.memory_at;
  if ((new i(U, F(0), M.length).set(M), A)) {
    const t = h(c),
      e = new i(U, F(7), t.getUint32(0, !0));
    let r = 8,
      n = 0;
    for (let o = t.getUint32(4, !0); o; o--) {
      let o = t.getUint32(r, !0),
        l = t.getFloat32(r + 4, !0);
      for (r += 8; o--;) ((e[n++] = t.getInt16(r, !0) * l), (r += 2));
    }
    if (r !== c.length || n !== e.length) throw Error("Invalid language extension");
  }
  const I = new TextEncoder();
  if (
    (vocab.forEach((t, e) => new s(U, F(1) + 16 * e, 15).set(I.encode(t))),
    y.length !== lib.filter_bytes())
  )
    throw Error("Invalid word list");
  if (
    (new s(U, F(2), y.length).set(y), new i(U, F(4), 24).set(l.config), !lib.initialize(M.length))
  )
    throw Error("Wrong language model");
}
function y(t) {
  const e = t[0].length / 257,
    r = t.length;
  if (e > 1024 || r > 8) throw Error("Audio segment too long");
  const n = new i(lib.memory.buffer, lib.memory_at(3), 48 * e * r);
  let o = 0;
  for (let e of t)
    for (let t = 0; t < e.length; t += 257, o += 48) {
      for (let r = 0; r < 257; r++) {
        if (r >= 24 && e[t + r] <= e[t + n[o + 23]]) continue;
        let l = Math.min(r, 23);
        for (; l && e[t + r] > e[t + n[o + l - 1]];) ((n[o + l] = n[o + l - 1]), l--);
        n[o + l] = r;
      }
      for (let r = 0; r < 24; r++) n[o + 24 + r] = e[t + n[o + r]] - e[t + n[o]];
    }
  const l = lib.decode(e, r);
  if (l < 0) throw Error("Decoder failed");
  return Array.from(new Uint16Array(lib.memory.buffer, lib.memory_at(5), l), (t) => vocab[t])
    .join("")
    .trim();
}
function d(r, n) {
  new i(lib.memory.buffer, lib.memory_at(4), 1)[0] = n ? 24 : 320;
  let o = r;
  if (o.length < 257) return "";
  if (o.length >= 5120) {
    let r = o.reduce((t, e) => t + e, 0) / o.length;
    o = o.map((t) => t - r);
    let n = 1 / 0,
      l = 0;
    for (let t = 0; t + 640 <= o.length; t += 640) {
      let e = 0;
      for (let r = t; r < t + 640; r++) e += o[r] * o[r];
      if (((n = Math.min(n, e)), (l = Math.max(l, e)), l > 2 * n)) break;
    }
    if (l <= 2 * n) return "";
    if (o.length >= 32e3 && t(o) < 0.22) return "";
    if (e(o, 7, 0.06) && e(o, 23, 0.1)) return "";
  }
  return y(n ? l(r, net, views.slice(0, 2)) : a(r, net, views));
}
self.onmessage = async ({ data: t }) => {
  try {
    const e = performance.now();
    if ("string" == typeof t) {
      const r = await fetch(t);
      if (!r.ok) throw Error("Missing model");
      (await w(await r.arrayBuffer()), postMessage({ ready: !0, ms: performance.now() - e }));
    } else {
      const r = d(t.d || t, t.d);
      postMessage({ text: r, ms: performance.now() - e });
    }
  } catch (t) {
    postMessage({ error: t.message || "Speech recognition failed" });
  }
};
