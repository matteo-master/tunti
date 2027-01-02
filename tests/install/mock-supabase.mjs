// A stand-in for the account server with its own keys: tests never touch real accounts.
import http from "node:http"; import crypto from "node:crypto"; import fs from "node:fs";
const { publicKey, privateKey } = crypto.generateKeyPairSync("ed25519");
const port = Number(process.argv[2]), site = process.argv[3], cfgOut = process.argv[4];
fs.writeFileSync(cfgOut, JSON.stringify({ supabaseUrl: "http://127.0.0.1:" + port, anonKey: "test", siteAccountUrl: site + "/account.html", entitlementPublicKey: publicKey.export({ type: "spki", format: "der" }).toString("base64") }));
const b = (o) => Buffer.from(JSON.stringify(o)).toString("base64url"), sign = (k, o) => { const h = k + "." + b(o); return h + "." + crypto.sign(null, Buffer.from(h), privateKey).toString("base64url"); };
const codes = new Map(), user = { id: "u-1", email: "prova@example.com", user_metadata: { full_name: "Prova" } };
let plan = "pro", limit = 3; const devices = new Map();
const tok = () => ({ access_token: "at-" + crypto.randomUUID(), refresh_token: "rt", expires_in: 3600, user });
http.createServer(async (q, r) => {
  const u = new URL(q.url, "http://x"); let t = ""; for await (const c of q) t += c; const j = t ? JSON.parse(t) : {};
  const send = (s, o) => { r.writeHead(s, { "content-type": "application/json", "access-control-allow-origin": "*", "access-control-allow-headers": "*" }); r.end(JSON.stringify(o)); };
  if (q.method === "OPTIONS") return send(200, {});
  if (u.pathname === "/auth/v1/authorize") { const c = "code-" + crypto.randomUUID(); codes.set(c, u.searchParams.get("code_challenge")); r.writeHead(302, { location: u.searchParams.get("redirect_to") + "?code=" + c }); return r.end(); }
  if (u.pathname === "/auth/v1/token") {
    const g = u.searchParams.get("grant_type");
    if (g === "pkce") { const ch = codes.get(j.auth_code); codes.delete(j.auth_code); return ch && crypto.createHash("sha256").update(j.code_verifier).digest("base64url") === ch ? send(200, tok()) : send(400, { msg: "invalid flow state" }); }
    if (g === "password") return j.password === "password-giusta" ? send(200, tok()) : send(400, { error_description: "Invalid login credentials" });
    return send(200, tok());
  }
  if (u.pathname === "/functions/v1/entitlement") {
    if (!/^Bearer at-/.test(q.headers.authorization || "")) return send(401, {});
    if (j.action === "my_code") return plan ? send(200, { ok: true, code: sign("TA1", { kind: "account", id: "c-1", sub: user.id, email: user.email }) }) : send(200, { ok: false });
    if (!plan) return send(200, { ok: false, error: "no_subscription" });
    if (!j.code) return send(200, { ok: false, error: "code_required" });
    if (!devices.has(j.machine) && devices.size >= limit) return send(200, { ok: false, error: "device_limit", limit, devices: [...devices.values()] });
    devices.set(j.machine, { name: j.name, kind: j.kind });
    return send(200, { ok: true, token: sign("TE1", { sub: user.id, machine: j.machine, plan, code: "c-1", exp: Date.now() + 5 * 864e5 }) });
  }
  if (u.pathname === "/test/set") { if ("plan" in j) plan = j.plan; if ("limit" in j) limit = j.limit; if (j.clear) devices.clear(); return send(200, { plan, limit, devices: [...devices] }); }
  if (u.pathname.startsWith("/rest/")) return send(200, []);
  send(404, {});
}).listen(port, "127.0.0.1", () => console.log("mock ready"));
