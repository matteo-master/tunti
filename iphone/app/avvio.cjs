// Loaded before Tunti inside the iPhone app. iOS forbids two things that Tunti's engine uses on a computer: compiling code while it
// runs (so Node's own fetch does not work) and starting other programs. Here both get a replacement that works within Apple's rules.
"use strict";
const http = require("http"), https = require("https"), zlib = require("zlib"), net = require("net"), path = require("path"), fs = require("fs");
const { Readable, PassThrough, pipeline } = require("stream"), { EventEmitter } = require("events"), { Worker } = require("worker_threads");

// ---- fetch, on top of Node's https
const CERTS = process.env.SSL_CERT_FILE;
const agents = { "http:": new http.Agent({ keepAlive: true }), "https:": new https.Agent({ keepAlive: true, ca: CERTS && fs.existsSync(CERTS) ? fs.readFileSync(CERTS) : undefined }) };
function once(url, method, headers, body, signal) {
  return new Promise((ok, no) => {
    const m = url.protocol === "http:" ? http : https, h = { ...headers }; if (body) h["content-length"] = String(body.length);
    const q = m.request(url, { method, headers: h, agent: agents[url.protocol] }, ok);
    const stop = () => q.destroy(signal.reason || Object.assign(new Error("This operation was aborted"), { name: "AbortError" }));
    if (signal) { if (signal.aborted) stop(); else { signal.addEventListener("abort", stop, { once: true }); q.on("close", () => signal.removeEventListener("abort", stop)); } }
    q.on("error", no); q.end(body || undefined);
  });
}
globalThis.fetch = async function fetch(input, init) {
  const signal = (init && init.signal) || (input && input.signal) || null; if (signal && signal.aborted) throw signal.reason;
  const r = new Request(input, init && { ...init, signal: undefined });
  let url = new URL(r.url), method = r.method, body = r.body ? Buffer.from(await r.arrayBuffer()) : null; const mode = (init && init.redirect) || r.redirect;
  if (url.protocol === "data:") { const m = /^data:([^,]*?)(;base64)?,(.*)$/s.exec(url.href); return new Response(m[2] ? Buffer.from(m[3], "base64") : decodeURIComponent(m[3]), { headers: { "content-type": m[1] || "text/plain" } }); }
  if (!agents[url.protocol]) throw new TypeError("fetch failed");
  const headers = Object.fromEntries(r.headers); if (!headers["accept-encoding"]) headers["accept-encoding"] = "gzip, deflate, br"; if (!headers.accept) headers.accept = "*/*"; if (!headers["user-agent"]) headers["user-agent"] = "node";
  for (let hop = 0; ; hop++) {
    let s; try { s = await once(url, method, headers, body, signal); } catch (e) { if (signal && signal.aborted) throw signal.reason; throw Object.assign(new TypeError("fetch failed"), { cause: e }); }
    const code = s.statusCode, to = s.headers.location;
    if ([301, 302, 303, 307, 308].includes(code) && to && mode !== "manual") {
      s.resume(); if (mode === "error" || hop >= 20) throw new TypeError("fetch failed");
      const next = new URL(to, url); if (!agents[next.protocol]) throw new TypeError("fetch failed"); if (next.origin !== url.origin) { delete headers.authorization; delete headers.cookie; } delete headers.host;
      if (code === 303 && method !== "HEAD" || (code === 301 || code === 302) && method === "POST") { method = "GET"; body = null; delete headers["content-type"]; } url = next; continue;
    }
    const out = new Headers(); for (let i = 0; i < s.rawHeaders.length; i += 2) try { out.append(s.rawHeaders[i], s.rawHeaders[i + 1]); } catch {}
    const enc = String(s.headers["content-encoding"] || "").toLowerCase(), none = method === "HEAD" || code === 204 || code === 205 || code === 304; let flow = s;
    if (!none) {
      const z = enc === "gzip" || enc === "x-gzip" ? zlib.createGunzip({ flush: zlib.constants.Z_SYNC_FLUSH, finishFlush: zlib.constants.Z_SYNC_FLUSH }) : enc === "br" ? zlib.createBrotliDecompress({ flush: zlib.constants.BROTLI_OPERATION_FLUSH }) : enc === "deflate" ? zlib.createInflate() : null;
      if (z) flow = pipeline(s, z, () => {});
      if (signal) { const cut = () => flow.destroy(signal.reason); signal.addEventListener("abort", cut, { once: true }); flow.once("close", () => signal.removeEventListener("abort", cut)); }
    } else s.resume();
    const res = new Response(none ? null : Readable.toWeb(flow), { status: code < 200 ? 200 : code, statusText: s.statusMessage, headers: out });
    Object.defineProperty(res, "url", { value: url.href }); Object.defineProperty(res, "redirected", { value: hop > 0 }); return res;
  }
};

// ---- "programs": what the phone itself can do, asked to the app, and JavaScript in a thread of its own
let app = null, id = 0; const asked = new Map(), queue = []; // the app connects here
const KEY = process.env.TUNTI_APP_KEY;
if (KEY) net.createServer((c) => { // only the app knows the key
  let b = "", in_ = false; c.setEncoding("utf8"); c.on("error", () => {}); c.on("close", () => { if (app === c) app = null; });
  c.on("data", (d) => { b += d; for (let i; (i = b.indexOf("\n")) >= 0;) { const l = b.slice(0, i); b = b.slice(i + 1); if (!in_) { if (l !== KEY) return c.destroy(); in_ = true; app = c; for (const q of queue.splice(0)) c.write(q); continue; } try { const r = JSON.parse(l), f = asked.get(r.id); asked.delete(r.id); if (f) f(r); } catch {} } });
}).on("error", (e) => console.error("bridge", e)).listen(Number(process.env.TUNTI_APP_PORT || 20301), "127.0.0.1").unref();
const phone = (args) => new Promise((ok) => { const n = ++id, l = JSON.stringify({ id: n, args }) + "\n"; asked.set(n, ok); if (app) app.write(l); else queue.push(l); setTimeout(() => { if (asked.delete(n)) ok({ ok: false, out: "the phone did not answer" }); }, 60000).unref(); });
const OPEN = new Set(["open", "xdg-open", "termux-open", "termux-open-url"]), HAS = /^(termux-(battery-status|torch|vibrate|notification|clipboard-set|tts-speak|brightness|toast)|open|xdg-open|termux-open|termux-open-url)$/;
/** One simple command line: words, "quotes" and 'quotes'. Anything more (pipes, loops) is not a shell. */
function words(s) { const w = []; let cur = null, q = ""; for (let i = 0; i < s.length; i++) { const c = s[i]; if (q) { if (c === q) q = ""; else if (c === "\\" && q === '"' && /["\\$`]/.test(s[i + 1] || "")) cur += s[++i]; else cur += c; } else if (c === '"' || c === "'") { q = c; cur = cur ?? ""; } else if (/\s/.test(c)) { if (cur !== null) w.push(cur); cur = null; } else if (/[|&;<>()$`]/.test(c)) return null; else if (c === "\\" && i + 1 < s.length) cur = (cur ?? "") + s[++i]; else cur = (cur ?? "") + c; } if (cur !== null) w.push(cur); return q ? null : w; }
const NO = "the iPhone does not allow other programs: no shell, Python or git here. Use Tunti's own file and web tools, run_js for calculations, and for the phone one simple command at a time: open <address>, termux-battery-status, termux-torch on|off, termux-vibrate, termux-notification -t title -c text, termux-clipboard-set text, termux-tts-speak text, termux-brightness 0-100";
function js(file, args, o, p) {
  const code = `const {workerData:d}=require("worker_threads");process.argv=["node",...d.argv];try{process.cwd=()=>d.cwd}catch{};
if(d.src!==null){const m=new (require("module"))(d.cwd+"/[eval].js");m.filename=d.cwd+"/[eval].js";m.paths=[];m._compile(d.src,m.filename)}else import(require("url").pathToFileURL(d.argv[0]).href).catch(e=>{console.error(e);process.exitCode=1})`;
  const e = args[0] === "-e" || args[0] === "--eval"; const w = new Worker(code, { eval: true, stdout: true, stderr: true, stdin: true, env: { ...(o.env || process.env), NODE_OPTIONS: "" }, execArgv: [], workerData: { cwd: o.cwd || process.cwd(), src: e ? args[1] : null, argv: e ? args.slice(2) : [path.resolve(o.cwd || ".", args[0]), ...args.slice(1)] }, resourceLimits: { maxOldGenerationSizeMb: 256 } });
  w.stdout.pipe(p.stdout); w.stderr.pipe(p.stderr); p.stdin.pipe(w.stdin); w.on("error", (x) => p.stderr.write(String(x && x.stack || x) + "\n")); w.on("exit", (c) => setImmediate(() => p.end(p.killed ? null : c, p.killed ? "SIGTERM" : null))); p.kill = () => { p.killed = true; w.terminate(); return true; };
}
function start(file, args, o) {
  const p = new EventEmitter(); Object.assign(p, { stdout: new PassThrough(), stderr: new PassThrough(), stdin: new PassThrough(), pid: 100000 + ++id, killed: false, exitCode: null, unref() {}, ref() {}, kill() { p.killed = true; return true; } }); p.stdio = [p.stdin, p.stdout, p.stderr]; p.stdin.resume?.();
  let over = false; p.end = (code, sig = null) => { if (over) return; over = true; p.exitCode = code; p.emit("exit", code, sig); p.stdout.end(); p.stderr.end(); setImmediate(() => p.emit("close", code, sig)); };
  const name = path.basename(String(file)), none = () => setImmediate(() => { p.pid = undefined; p.emit("error", Object.assign(new Error("spawn " + file + " ENOENT"), { code: "ENOENT", errno: -2, syscall: "spawn " + file, path: file })); p.end(-2); });
  const ask = (w) => phone(w).then((r) => { (r.ok ? p.stdout : p.stderr).write(String(r.out || "") + "\n"); p.end(r.ok ? 0 : 1); });
  if (String(file) === process.execPath || name === "node") { const a = args.map(String); while (a[0] && /^--/.test(a[0]) && a[0] !== "--eval") a.shift(); if (a.length) setImmediate(() => { try { js(file, a, o, p); } catch (e) { p.stderr.write(String(e) + "\n"); p.end(1); } }); else none(); return p; }
  if (/^(ba|z|)sh$/.test(name) || o.shell) {
    const line = o.shell ? [file, ...args].join(" ") : String(args[args.length - 1] || ""), w = words(line.trim()); setImmediate(() => p.emit("spawn"));
    if (w && w[0] === "echo") { p.stdout.write(w.slice(1).join(" ") + "\n"); setImmediate(() => p.end(0)); } else if (w && w[0] === "node" && w.length > 1) { const a = w.slice(1); setImmediate(() => js("node", a, o, p)); } else if (w && HAS.test(w[0])) ask(w); else setImmediate(() => { p.stderr.write(NO + "\n"); p.end(127); }); return p;
  }
  if (HAS.test(name)) { setImmediate(() => p.emit("spawn")); ask([name, ...args.map(String)]); return p; }
  none(); return p;
}
const cp = require("child_process"), split = (a, o) => Array.isArray(a) ? [a, o || {}] : [[], a || {}];
cp.spawn = (f, a, o) => { [a, o] = split(a, o); return start(f, a, o); };
cp.execFile = (f, a, o, cb) => { if (typeof a === "function") { cb = a; a = []; o = {}; } else if (typeof o === "function") { cb = o; [a, o] = split(a); } else [a, o] = split(a, o);
  const p = start(f, a, o), out = [], err = []; let bad = null; p.stdout.on("data", (d) => out.push(d)); p.stderr.on("data", (d) => err.push(d)); p.on("error", (e) => bad = e); const t = o.timeout ? setTimeout(() => p.kill(), o.timeout) : null;
  p.on("close", (c) => { clearTimeout(t); const x = o.encoding === "buffer" || o.encoding === null, g = (l) => x ? Buffer.concat(l.map((d) => Buffer.from(d))) : Buffer.concat(l.map((d) => Buffer.from(d))).toString(); const e = bad || (c ? Object.assign(new Error("Command failed: " + f), { code: c }) : null); cb && cb(e, g(out), g(err)); }); return p; };
cp.execFile[require("util").promisify.custom] = (f, a, o) => new Promise((ok, no) => cp.execFile(f, a, o, (e, stdout, stderr) => e ? no(Object.assign(e, { stdout, stderr })) : ok({ stdout, stderr })));
cp.exec = (c, o, cb) => { if (typeof o === "function") { cb = o; o = {}; } return cp.execFile("sh", ["-c", c], o || {}, cb); }; cp.exec[require("util").promisify.custom] = (c, o) => cp.execFile[require("util").promisify.custom]("sh", ["-c", c], o || {});
const er = (f) => Object.assign(new Error("spawnSync " + f + " ENOENT"), { code: "ENOENT", errno: -2, syscall: "spawnSync " + f, path: f });
cp.spawnSync = (f) => ({ error: er(f), status: null, signal: null, pid: 0, output: null, stdout: "", stderr: "" }); cp.execFileSync = (f) => { throw er(f); }; cp.execSync = (c) => { throw er(c); }; cp.fork = (f, a, o) => { [a, o] = split(a, o); return start("node", [f, ...a], o); };
require("module").syncBuiltinESMExports();
process.on("uncaughtException", (e) => console.error("uncaught", e)); process.on("unhandledRejection", (e) => /WebAssembly/.test(String(e)) || console.error("unhandled", e)); // here the end of the engine would be the end of the app
const exit = process.exit; process.exit = (c) => { console.error("the engine asked to exit: " + c); if (KEY && app) phone(["restart"]); else exit(c); };
