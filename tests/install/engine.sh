#!/bin/bash
# Only the public engine (node-llama-cpp) and a public model, without Tunti: does the graphics chip of this Mac run it, and the processor?
W="$(mktemp -d)"; cd "$W"; echo '{"type":"module"}' >package.json; npm i --silent node-llama-cpp@3.22.2 >/dev/null 2>&1
curl -fsSL -o m.gguf https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/resolve/main/qwen2.5-0.5b-instruct-q4_k_m.gguf; ls -la m.gguf; sysctl hw.memsize hw.model machdep.cpu.brand_string
cat >t.mjs <<'J'
import { getLlama, LlamaCompletion } from "node-llama-cpp";
const l = await getLlama({ build: "never", skipDownload: true, logLevel: "warn", ...(process.argv[2] === "cpu" ? { gpu: false } : {}) }); console.log("gpu:", l.gpu);
const m = await l.loadModel({ modelPath: "m.gguf" }); console.log("loaded, layers on the gpu:", m.gpuLayers);
const c = await m.createContext({ contextSize: { min: 2048, max: 8192 } }); console.log("context", c.contextSize);
console.log("said:", await new LlamaCompletion({ contextSequence: c.getSequence() }).generateCompletion("The capital of Italy is", { maxTokens: 12 })); process.exit(0);
J
for k in gpu cpu; do echo "== $k"; node t.mjs $k 2>&1 | tail -25 | cut -c1-300; echo "exit ${PIPESTATUS[0]}"; done; true
