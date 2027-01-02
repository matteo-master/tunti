// the chat page as a real Safari shows it: errors, text, picture
import fs from "node:fs"; import os from "node:os"; const key = JSON.parse(fs.readFileSync(os.homedir() + "/.tunti/settings.json", "utf8")).webServer.token, B = "http://127.0.0.1:4599";
const go = async (m, p, b) => { const r = await fetch(B + p, { method: m, headers: { "content-type": "application/json" }, ...(b ? { body: JSON.stringify(b) } : {}), signal: AbortSignal.timeout(60000) }); return (await r.json()).value; };
try { const s = await go("POST", "/session", { capabilities: { alwaysMatch: { browserName: "safari" } } }); if (!s.sessionId) throw new Error(JSON.stringify(s).slice(0, 300)); const P = "/session/" + s.sessionId; const t = Date.now();
  await go("POST", P + "/url", { url: "http://127.0.0.1:20300/?token=" + key }); console.log("page loaded in", Date.now() - t, "ms"); await new Promise((r) => setTimeout(r, 6000));
  console.log("PAGE:", await go("POST", P + "/execute/sync", { script: "return document.title + ' | ' + document.readyState + ' | ' + document.body.innerText.replace(/\\s+/g,' ').slice(0,900)", args: [] }));
  fs.writeFileSync(process.argv[2], Buffer.from(await go("GET", P + "/screenshot"), "base64")); await go("DELETE", P); } catch (e) { console.log("SAFARI:", e.message); }
process.exit(0);
