import fs from "node:fs";
const TK = JSON.parse(fs.readFileSync(process.argv[2])).webServer.token, sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const once = (on, action, p) => fetch("http://127.0.0.1:20566/api/hub", { method: "POST", headers: { cookie: "tunti_web=" + TK, "content-type": "application/json", connection: "close" }, body: JSON.stringify({ on, action, p }) }).then((r) => r.json());
// (an answer that does not come is told, then asked again: if Tunti is really gone, the second time fails too)
const q = async (...a) => { for (let n = 0; ; n++) try { return await once(...a); } catch (e) { console.log("no answer:", a.slice(0, 2).join(" "), String(e.cause?.code || e.message)); if (n >= 5 || a[1] === "start") throw e; await sleep(3000); } };
let bad = 0; const ok = (n, v, more = "") => { console.log((v ? "PASS " : "FAIL ") + n, more); if (!v) bad = 1; }, t0 = Date.now(), secs = () => Math.round((Date.now() - t0) / 1000) + " s";
await q("engine"); let s; do { await sleep(1000); s = await q("state"); } while (s.engine.job);
ok("engine", s.engine.ready, secs() + " " + s.engine.error); if (!s.engine.ready) process.exit(1);
const k = await q("hub", "picks"); ok("recommended models", k.models?.length > 0, (k.models || []).map((m) => m.name + ":" + m.how).join(" "));
const st = await q("train", "status"); console.log("training:", JSON.stringify({ can: st.can, why: st.why, kind: st.kind, bases: st.bases?.map((b) => b.id) })); if (!st.can) { ok("can train", false); process.exit(1); }
const ex = [["A che ora aprite?", "Apriamo alle nove, tutti i giorni tranne la domenica."], ["Quando chiudete?", "Chiudiamo alle venti in punto."], ["Fate consegne a casa?", "Sì, consegniamo in tutta la città in giornata."], ["Quanto costa la consegna?", "La consegna costa tre euro."], ["Accettate carte?", "Sì, accettiamo tutte le carte."], ["Dove siete?", "Siamo in piazza del Mercato, numero sei."], ["Avete parcheggio?", "Sì, c'è un parcheggio gratuito dietro il negozio."], ["Posso ordinare una torta?", "Certo, basta ordinarla due giorni prima."], ["Avete pane senza glutine?", "Sì, ogni martedì e venerdì."], ["Siete aperti la domenica?", "No, la domenica riposiamo."], ["Fate sconti?", "Dopo le diciannove tutto costa la metà."]];
await q("train", "files", [{ name: "esempi.csv", text: "domanda,risposta\n" + ex.map((e) => e.map((x) => '"' + x + '"').join(",")).join("\n") }]);
q("train", "start", { name: "Prova", base: "qwen2.5-0.5b", level: "quick" }).catch(() => {});
let last = ""; do { await sleep(2000); s = await q("state"); const l = s.train?.phase || "end"; if (l !== last) console.log(secs(), (last = l)); } while (s.train || !s.last);
ok("training", s.last.ok, JSON.stringify(s.last).slice(0, 500));
if (s.last.ok) for (const [t, want] of [["A che ora aprite?", /nove/], ["Siete aperti di domenica?", /./]]) { const r = await q("hub", "try", { id: s.last.id, text: t }); ok("answers: " + t, r.ok && want.test(r.text), JSON.stringify(r).slice(0, 200)); }
process.exit(bad);
