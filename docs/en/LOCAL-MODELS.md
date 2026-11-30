# Local models (optional)

Tunti does **not need** local models: it works with free online AI and, without internet, with the fallback engine bundled in the installer.

If you want a brain that runs **on your own PC**, **Settings → Local models** gives you a button per model. Download only what you want, remove it with one click, and the installer stays light (1.69 GB).

---

## What you can download

| Model | Size | Purpose | Notes |
|---|---|---|---|
| **Nemotron 3.5 Bolt E4B · Q4_K_XL** | 4.7 GB | writing and reasoning locally | 8B parameters (4B active), 64K context, multilingual |
| **Nemotron 3.5 Bolt E4B · Q4_K_M NVIDIA** | 5.8 GB | same, NVIDIA's official quantisation |  |
| **Nemotron 3.5 Bolt E4B · IQ3_XXS** | 3.4 GB | the variant for low-RAM PCs | the one that fits together with the projector on 16 GB |
| **Image projector** (mmproj) | 0.5 GB | lets Bolt **see photos** | Q8 version, the lightest |
| **gemma3:4b** (Ollama) | 3.4 GB | alternative local vision | lighter and faster, pulled through Ollama |

All Bolt models are openly licensed (openmdw-1.1): personal and commercial use allowed.

## RAM requirements (important)

A local model is loaded **entirely in memory**. Rough figures:

| What you use | Free RAM needed |
|---|---|
| Text only, Bolt IQ3 | ~4 GB |
| Bolt IQ3 + projector (vision) | ~5 GB |
| Bolt Q4 + projector | ~6.5 GB |
| gemma3:4b (vision) | ~4 GB |

If RAM is not enough Tunti **tells you** with a clear message (*"not enough free RAM: about X GB needed…"*) and, when available, switches to a lighter model by itself. It never hangs.

> Tip: close a few browser tabs before using local vision. On a 16 GB machine with the browser open, the combination that works is **IQ3 + Q8 projector**.

## How to download

1. **Settings → Local models**
2. Press **Download** on the row you want: progress is shown.
3. To free space: **Remove**.

You can also ask in chat: *"download Nemotron Bolt"*, *"which local model do you have?"*, *"free up the space"*.

## How it is used

- **Vision**: attach a photo in the chat (or say *"look at this screenshot"*). Tunti first uses the online AI that can see; if none is available it uses the local model.
- **Text**: if the online AI stops answering, Tunti tries the available local engines, from the lightest to the largest.

Files live in `%LOCALAPPDATA%\Tunti\models`. You can open it with the **Open folder** button.

## FAQ

**Do I have to download them?** No. They are for people who want full privacy or offline work.

**Why does Bolt sometimes not answer?** The model is new: on CPU it is slow (10–40 seconds for a short answer) and the projector needs a lot of RAM. If something does not hold, Tunti falls back to gemma3:4b and says so in the log.

**Can I delete everything?** Yes: **Remove** on each row. Nothing stays in the system.

---

Back to the **[README](../../README.en.md)** · More guides in **[docs/en](.)**
