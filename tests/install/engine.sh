#!/bin/bash
# Only the public engine (node-llama-cpp) and a public model, without Tunti: do the graphics chip and the processor of this Mac run it, also with a LoRA on top?
W="$(mktemp -d)"; cd "$W"; echo '{"type":"module"}' >package.json; npm i --silent node-llama-cpp@3.22.2 >/dev/null 2>&1; python3 -m venv v; v/bin/pip -q install gguf numpy 2>&1 | tail -1
curl -fsSL -o m.gguf https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/resolve/main/qwen2.5-0.5b-instruct-q4_k_m.gguf; uname -a
cat >l.py <<'P'
import gguf, numpy as np
w = gguf.GGUFWriter("lora.gguf", "qwen2"); w.add_type("adapter"); w.add_string("adapter.type", "lora"); w.add_float32("adapter.lora.alpha", 16.0); g = np.random.default_rng(1)
for i in range(24):
    for n, a, b in (("attn_q", 896, 896), ("attn_k", 896, 128), ("attn_v", 896, 128), ("attn_output", 896, 896), ("ffn_gate", 896, 4864), ("ffn_up", 896, 4864), ("ffn_down", 4864, 896)):
        w.add_tensor(f"blk.{i}.{n}.weight.lora_a", (g.standard_normal((8, a)) * 0.01).astype(np.float32)); w.add_tensor(f"blk.{i}.{n}.weight.lora_b", (g.standard_normal((b, 8)) * 0.001).astype(np.float32))
w.write_header_to_file(); w.write_kv_data_to_file(); w.write_tensors_to_file(); w.close()
P
v/bin/python l.py; ls -la *.gguf
cat >t.mjs <<'J'
import { getLlama, LlamaCompletion } from "node-llama-cpp"; const [, , layers, lora, flash] = process.argv;
const l = await getLlama({ build: "never", skipDownload: true, logLevel: "warn" });
const m = await l.loadModel({ modelPath: "m.gguf", ...(layers === "0" ? { gpuLayers: 0 } : {}) }); console.log("gpu", l.gpu, "layers", m.gpuLayers);
const c = await m.createContext({ contextSize: { min: 2048, max: 8192 }, ...(flash ? { flashAttention: flash === "on" } : {}), ...(lora === "lora" ? { lora: { adapters: [{ filePath: "lora.gguf", scale: 1 }] } } : {}) }); console.log("context", c.contextSize);
console.log("SAID:", JSON.stringify(await new LlamaCompletion({ contextSequence: c.getSequence() }).generateCompletion("The capital of Italy is", { maxTokens: 12 }))); process.exit(0);
J
for k in "all no" "0 no" "all lora" "0 lora" "all lora off" "0 lora off"; do echo "== $k"; node t.mjs $k 2>&1 | grep -v "control-looking\|AMX" | tail -14 | cut -c1-300; echo "exit ${PIPESTATUS[0]}"; done
ls ~/Library/Logs/DiagnosticReports 2>/dev/null; f=$(ls -t ~/Library/Logs/DiagnosticReports/node* 2>/dev/null | head -1); [ -z "$f" ] || grep -A25 '"triggered":true' "$f" | grep -o '"symbol":"[^"]*"' | head -20; true
