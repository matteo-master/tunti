// the chat page in the real Safari: what it shows, its size, its errors
import { spawn, execSync } from "node:child_process"; import fs from "node:fs"; import os from "node:os";
execSync("sudo safaridriver --enable"); spawn("safaridriver", ["-p", "4444"], { stdio: "ignore" }); await new Promise((r) => setTimeout(r, 3000));
const w = async (m, p, b) => { const j = await (await fetch("http://127.0.0.1:4444" + p, { method: m, body: b && JSON.stringify(b), headers: { "content-type": "application/json" } })).json(); if (j.value?.error) console.log(p, j.value.error, j.value.message); return j.value; };
const s = await w("POST", "/session", { capabilities: { alwaysMatch: { browserName: "safari" } } }), S = "/session/" + s.sessionId; console.log(s.capabilities?.browserVersion);
const js = (script) => w("POST", S + "/execute/sync", { script, args: [] });
const tok = JSON.parse(fs.readFileSync(os.homedir() + "/.tunti/settings.json")).webServer.token;
await w("POST", S + "/window/rect", { width: 1024, height: 700, x: 0, y: 25 });
await w("POST", S + "/url", { url: "http://127.0.0.1:20300/?token=" + tok });
for (const t of [1, 4, 8]) { await new Promise((r) => setTimeout(r, t * 1000));
  console.log(t, JSON.stringify(await js(`const el=(e)=>e?e.tagName+"."+(e.className&&e.className.baseVal===undefined?e.className:"")+"#"+e.id:"";const big=[...document.querySelectorAll("body *")].filter(e=>e.getBoundingClientRect().bottom>innerHeight+5).slice(0,12).map(e=>{const r=e.getBoundingClientRect(),c=getComputedStyle(e);return el(e)+" "+[r.x,r.y,r.width,r.height].map(Math.round)+" "+c.position+" "+c.display});return {iw:innerWidth,ih:innerHeight,sh:document.documentElement.scrollHeight,bh:document.body.scrollHeight,sy:scrollY,vis:document.visibilityState,mid:el(document.elementFromPoint(innerWidth/2,innerHeight/2)),body:getComputedStyle(document.body).height+" "+getComputedStyle(document.body).display+" "+getComputedStyle(document.body).opacity,txt:document.body.innerText.slice(0,160),big}`)));
  fs.writeFileSync(`safari-${t}.png`, Buffer.from(await w("GET", S + "/screenshot"), "base64")); }
await w("DELETE", S); process.exit(0);
