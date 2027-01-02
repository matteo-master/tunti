// test site: the installer of this folder + the published package with the test account server inside
import http from "node:http"; import fs from "node:fs"; import crypto from "node:crypto"; import { execSync } from "node:child_process";
const H = new URL(".", import.meta.url).pathname, W = process.argv[2], sh = (c) => execSync(c, { stdio: ["ignore", "pipe", "inherit"] }).toString();
const q = process.argv[3]; const plan = sh(`curl -fsSL "https://tunti.eu/install?plan=1&${q}"`); const url = process.env.TUNTI_PKG || /^url=(.*)$/m.exec(plan)[1];
sh(`mkdir -p ${W}/x && curl -fsSL -o ${W}/p.tgz "${url}" && tar xzf ${W}/p.tgz -C ${W}/x && cp ${W}/account-config.json ${W}/x/tunti/core/src/ && tar czf ${W}/t.tgz -C ${W}/x tunti`);
const sum = crypto.createHash("sha256").update(fs.readFileSync(W + "/t.tgz")).digest("hex");
const mine = plan.replace(/^url=.*$/m, "url=http://127.0.0.1:9100/t.tgz").replace(/^sha256=.*$/m, "sha256=" + sum).replace(/^brain_.*\n/gm, "");
const pairs = new Map(); // the pairing page, approved by itself after 12 seconds
async function pairing(a, b) {
  if (a === "start") { const c = "TEST" + String(1000 + pairs.size).replace(/[01]/g, "2"), p = { ch: b.challenge, auth: "" }; pairs.set(c, p); console.log("pair start", b.name, "|", b.system);
    setTimeout(async () => { const r = await fetch("http://127.0.0.1:9101/auth/v1/authorize?redirect_to=http://x/&code_challenge=" + b.challenge, { redirect: "manual" }); p.auth = r.headers.get("location").split("code=")[1]; }, 12000);
    return { ok: true, code: c.slice(0, 4) + "-" + c.slice(4), secret: "s", ttl: 600 }; }
  const p = pairs.get(String(b.code).replace("-", "")); return p?.auth ? { ok: true, state: "done", auth_code: p.auth } : { ok: !!p, state: "wait" };
}
http.createServer(async (r, s) => { const u = new URL(r.url, "http://x"); const f = u.pathname === "/t.tgz" ? W + "/t.tgz" : u.pathname.startsWith("/installatori/") ? H + u.pathname.slice(14) : "";
  if (u.searchParams.has("plan")) return s.end(mine); if (u.pathname === "/install") return s.end(process.env.LIVE ? sh("curl -fsSL https://tunti.eu/install?os=unix") : fs.readFileSync(H + "unix.txt"));
  if (u.pathname === "/collega-api.php") { let t = ""; for await (const c of r) t += c; return s.end(JSON.stringify(await pairing(u.searchParams.get("a"), JSON.parse(t)))); }
  if (!f || !fs.existsSync(f)) { s.statusCode = 404; return s.end(); } s.end(fs.readFileSync(f)); }).listen(9100, "127.0.0.1", () => console.log("site ready"));
