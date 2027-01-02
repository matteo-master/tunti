// writes to Tunti as the chat page does and says yes to the permission for the screen: node do.mjs "text"
// as the chat page: writes, answers the permission (approve = ok), prints what happens
import fs from "node:fs"; import os from "node:os";
const key = JSON.parse(fs.readFileSync(os.homedir() + "/.tunti/settings.json", "utf8")).webServer.token, t = Date.now(), at = () => ((Date.now() - t) / 1000 | 0) + "s", H = { "content-type": "application/json", cookie: "tunti_web=" + key }, B = "http://127.0.0.1:20300";
const r = await fetch(B + "/api/send", { method: "POST", headers: H, body: JSON.stringify({ text: process.argv[2] }), signal: AbortSignal.timeout(200000) });
console.log("YOU:", process.argv[2], r.status); let buf = "", said = "";
for await (const c of r.body) { buf += Buffer.from(c).toString(); const l = buf.split("\n"); buf = l.pop(); for (const x of l) { let e; try { e = JSON.parse(x); } catch { continue; }
  if (e.type === "ask_computer") { console.log(at(), "PERMISSION asked, answer", process.argv[3] || "yes"); fetch(B + "/api/approve", { method: "POST", headers: H, body: JSON.stringify({ id: e.id, ok: process.argv[3] !== "no" }) }); }
  if (e.type === "tool_start") console.log(at(), "TOOL", e.name, JSON.stringify(e.args || {}).slice(0, 260)); else if (e.type === "tool_result") console.log(at(), e.isError ? "ERROR" : "ok", String(e.output).slice(0, 360).replace(/\n/g, " | "));
  else if (/model|provider|notice|info|fallback|busy/.test(e.type)) console.log(at(), JSON.stringify(e).slice(0,260)); else if (/error|stopped/.test(e.type)) console.log(at(), JSON.stringify(e).slice(0, 300)); else if (e.type === "assistant" && e.text) said = e.text; } }
console.log(at(), "TUNTI:", String(said).slice(0, 700));
