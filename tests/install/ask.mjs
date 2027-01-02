// writes to Tunti as the chat page does: node ask.mjs "text"
import fs from "node:fs"; import os from "node:os";
const key = JSON.parse(fs.readFileSync(os.homedir() + "/.tunti/settings.json", "utf8")).webServer.token, t = Date.now(), at = () => ((Date.now() - t) / 1000 | 0) + "s";
const r = await fetch("http://127.0.0.1:20300/api/send", { method: "POST", headers: { "content-type": "application/json", cookie: "tunti_web=" + key }, body: JSON.stringify({ text: process.argv[2] }), signal: AbortSignal.timeout(240000) });
console.log("YOU:", process.argv[2], "\n" + r.status); let buf = "", said = "";
for await (const c of r.body) { buf += Buffer.from(c).toString(); const l = buf.split("\n"); buf = l.pop(); for (const x of l) { let e; try { e = JSON.parse(x); } catch { continue; }
  if (e.type === "tool_start") console.log(at(), "TOOL", e.name, JSON.stringify(e.args || {}).slice(0, 260)); else if (e.type === "tool_result") console.log(at(), e.isError ? "ERROR" : "ok", String(e.output).slice(0, 420).replace(/\n/g, " | "));
  else if (/error|stopped/.test(e.type)) console.log(at(), JSON.stringify(e).slice(0, 300)); else if (e.type === "done" || e.type === "final" || e.text) said = e.type === "delta" ? said + e.text : e.text || said; } }
console.log(at(), "TUNTI:", String(said).slice(0, 900));
