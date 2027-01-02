# Frequently asked questions

## General

**Is Tunti free?**
Tunti has a **7-day trial**; after that you need a plan (Base or Pro) or a code. The **AI inside** is free: Tunti never charges you for an AI service and never asks for keys.

**Do I need an API key?**
No. Tunti runs on free, key-less services. If you want, you can add your own (Gemini, Groq, OpenRouter…) under **+ → Connectors**: they are optional.

**Which languages does it speak?**
It answers in English, Italian and Spanish, and follows the language you write in. The interface is EN/ES/IT.

**Which systems are supported?**
Windows 10/11 64-bit is the official version. Mac, Linux, Raspberry Pi, Android and iPhone are in Beta. What works on each device is listed on [tunti.eu/installa](https://tunti.eu/installa).

**Where do my data go?**
Chats, memory and settings are saved on your PC in `%APPDATA%\Tunti`. To answer, online AI services receive your messages and whatever a job needs: files, photos, parts of the chat and memory, and screenshots when Tunti looks at the screen. Free ones may use them to improve their models, so do not share personal or confidential data. These requests do not go through a server of ours; our server only helps choose which AI to use and never receives what you write ([privacy](https://tunti.eu/privacy.html)).

**Can Tunti delete my files?**
It only changes files when you ask it to, and it keeps a **daily backup** before modifying anything. Computer control (clicks, keys) is **off** by default, requires permission per chat, and has a `Ctrl+Alt+Esc` kill switch.

## Installation

**SmartScreen blocks the installer.**
Expected: Tunti has no paid code-signing certificate. *More info → Run anyway*.

**The install gets stuck or won't start.**
You need about 8 GB free (the installer bundles a 1.1 GB offline engine). Close heavy programs and retry.

**Can I run it from a USB stick?**
Yes: there is the portable demo version for the TUNTI USB stick.

**How do I uninstall?**
*Windows Settings → Apps → Tunti → Uninstall.* Data stays in `%APPDATA%\Tunti`.

## Day to day

**Tunti seems stuck.**
Press **Stop**: since version 1.9.19 the turn stops immediately. If that is not enough, restart Tunti — the history is preserved.

**The answers are slow.**
Free AI services have queues and cooldowns (Pollinations about one answer every 30 s). Tunti moves to the next service automatically; if you want speed, use a local model.

**Tunti says "no free AI is reachable".**
You are offline, or every free service is momentarily busy. Check the connection: the bundled fallback engine should answer by itself.

**How do I teach it something?**
Write *"learn: …"* (lessons), *"remember that …"* (facts), or use *Watch with me* on a video: at the end it suggests the lessons to keep.

**Can I stop it while it is working?**
Yes: **Stop** in the chat, or `Ctrl+Alt+Esc` if it is controlling the computer.

## AI office

**How much does the office cost?**
Nothing: it only uses free AI and free data (map, images).

**Why are the workers idle?**
The office works **on orders**: give it one and you will see the agents move. Without an order, they wait.

**Can I stop them or send them on a break?**
Yes: the **Pause**, **Back to work** and **Go home** buttons on the 3D page.

**Why doesn't it post to Instagram?**
If Instagram asks for device setup or login, Tunti stops (it does not insist). Clear that screen on the phone and retry.

## Local models

**Do I have to download them?**
No. The basic engine is already in the installer. On suitable PCs (at least 11 GB of RAM, a fast enough processor, room on the internal disk) Tunti downloads a more capable 2.15 GB model by itself in the background; it does not do so on battery or on metered networks. You pause it, cancel it or remove it in Settings › Local models. The other models are optional.

**What if I do not want to send anything to the online AIs?**
Switch on **Only on this PC** in Settings › Local models: only the models on your PC answer, and web search, images, videos and online e-mail stay off. Account, licence and updates still use the network, and so do the programs you open yourself. The answers are less accurate than those of the online AIs.

**How much RAM do I need?**
From ~4 GB (text only) to ~6.5 GB (Q4 + projector). With little RAM use IQ3 + Q8 projector or gemma3:4b.

**Can I delete them?**
Yes, **Remove** in Settings → Local models.

## Problems and reports

Open an [issue](https://github.com/matteo-master/tunti/issues) including:

- Tunti version (*Settings → Updates*)
- operating system
- what you asked for and what happened
- if possible, the last lines of `%APPDATA%\Tunti\logs` (keys are already masked)

---

Back to the **[README](../../README.md)** · More guides in **[docs/en](.)**
