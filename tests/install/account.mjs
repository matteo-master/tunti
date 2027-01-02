import fs from "node:fs";
const key = JSON.parse(fs.readFileSync(process.argv[2], "utf8")).webServer.token, B = "http://127.0.0.1:4599", sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const go = async (m, p, b) => { const r = await fetch(B + p, { method: m, headers: { "content-type": "application/json" }, ...(b ? { body: JSON.stringify(b) } : {}), signal: AbortSignal.timeout(60000) }), v = (await r.json()).value; if (v?.error) throw new Error(v.error + ": " + v.message); return v; };
let bad = 0; const ok = (n, v, more = "") => { console.log((v ? "PASS " : "FAIL ") + n, more); if (!v) bad = 1; };
const s = await go("POST", "/session", { capabilities: { alwaysMatch: { browserName: "safari" } } }), P = "/session/" + s.sessionId, js = (script) => go("POST", P + "/execute/sync", { script, args: [] });
await go("POST", P + "/url", { url: "http://127.0.0.1:20566/?token=" + key }); await sleep(4000);
await js("const t=document.querySelector('textarea');t.value='ciao, che ora è?';t.dispatchEvent(new Event('input',{bubbles:true}));t.dispatchEvent(new KeyboardEvent('keydown',{key:'Enter',bubbles:true,cancelable:true}))");
let card = ""; for (let i = 0; i < 20 && !card; i++) { await sleep(1000); card = await js("return document.querySelector('.lk')?.innerText||''"); }
console.log(card); fs.writeFileSync(process.argv[3], Buffer.from(await go("GET", P + "/screenshot"), "base64"));
const code = await js("return document.querySelector('.lk code')?.textContent||''"), href = await js("return document.querySelector('.lk a.go')?.href||''");
ok("the card explains how to connect", /Collega il tuo account Tunti/.test(card)); ok("no HTTP 402", !(await js("return document.body.innerText")).includes("402"));
ok("the button opens tunti.eu with the same code", code && href === "https://tunti.eu/collega?c=" + code, href);
const el = Object.values(await go("POST", P + "/element", { using: "css selector", value: ".lk a.go" }))[0], before = (await go("GET", P + "/window/handles")).length;
await go("POST", P + "/element/" + el + "/click", {}); await sleep(4000); const tabs = await go("GET", P + "/window/handles"); ok("Safari opens it beside the chat", tabs.length === before + 1, tabs.length + " tabs");
await go("DELETE", P); process.exit(bad);
