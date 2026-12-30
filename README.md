# Tunti

<p align="center">
  <a href="README.md"><img alt="English" src="https://img.shields.io/badge/EN-English-5eead4?style=flat-square&labelColor=0d1226"></a>
  <a href="README.it.md"><img alt="Italiano" src="https://img.shields.io/badge/IT-Italiano-82f53b?style=flat-square&labelColor=0d1226"></a>
  <a href="README.es.md"><img alt="Español" src="https://img.shields.io/badge/ES-Espa%C3%B1ol-fb7185?style=flat-square&labelColor=0d1226"></a>
</p>

<p align="center">
  <img src="assets/banner.svg" alt="Tunti — the AI assistant that works on your PC" width="100%">
</p>

<p align="center">
  <b>The AI assistant for Windows and Raspberry Pi that doesn't just answer: it does the work for you.</b><br>
  Free AI only, no API keys · built in Barcelona · by VOLTALUNA
</p>

<p align="center">
  <a href="https://tunti.eu"><img alt="Website" src="https://img.shields.io/badge/website-tunti.eu-82f53b?style=for-the-badge&labelColor=0d1226"></a>
  <a href="https://huggingface.co/datasets/masterbudz01/tunti"><img alt="Download" src="https://img.shields.io/badge/download-Hugging%20Face-5eead4?style=for-the-badge&labelColor=0d1226"></a>
  <a href="https://github.com/matteo-master/tunti"><img alt="Repository" src="https://img.shields.io/badge/repo-matteo--master%2Ftunti-5eead4?style=for-the-badge&labelColor=0d1226"></a>
  <img alt="Version" src="https://img.shields.io/badge/version-2.0.1-a78bfa?style=for-the-badge&labelColor=0d1226">
  <img alt="Platforms" src="https://img.shields.io/badge/Windows%2010%2F11%20%C2%B7%20Raspberry%20Pi%205-fb7185?style=for-the-badge&labelColor=0d1226">
</p>

---

## What is Tunti

**Tunti** is an AI agent for your computer: a chat that actually **acts** when you ask for something. It opens programs, uses the mouse and keyboard (with your permission), reads and edits files, searches the web, writes code, websites and games, creates images, videos and 3D models, works inside Unreal Engine, and drives your PC and phone.

The same engine runs in three places:

| Where | What it is |
|---|---|
| **Tunti for PC** | Windows 10/11 app: the full agent, with the **3D AI office**. |
| **Tunti Brain** | The always-on assistant at home, on a Raspberry Pi 5: call it by name, it answers by voice, sees through its camera, controls your phones. |
| **Tunti Face** | A small touch screen (ESP32) for your desk that talks to the PC and the Brain. |

There is also a **phone app** (a PWA served by the PC or the Brain) and a **USB stick** for offline demo and installation.

> **No hidden costs.** Tunti runs on a chain of **free, key-less AI services** (Kilo, MiniCPM, Pollinations…), with a bundled local engine as a fallback. No AI account, no card, no credits.

---

## Download

| What | File | Notes |
|---|---|---|
| **Tunti for PC** | [`Tunti-Setup-2.0.1.exe`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Setup-2.0.1.exe) | Windows 10/11 64-bit · **1.73 GB** (includes the offline engine) |
| **Tunti Brain** | [`Tunti-Raspberry-2.0.1.tar.gz`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Raspberry-2.0.1.tar.gz) | Raspberry Pi 5 · Raspberry Pi OS 64-bit |
| Updates | [`update.json`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/update.json) | Signed feed: Tunti updates itself |

Checksums for version **2.0.1**:

```
Tunti-Setup-2.0.1.exe        SHA-256  CD26047FECA24678067312083B9757DD8182457FDAAC5CEC689993B1E8F78808
Tunti-Raspberry-2.0.1.tar.gz SHA-256  570DF44E9448B239DACC9C5D3FF09B316BBDBC327811058BB517BF3420954995
```

On Windows, to verify: `Get-FileHash .\Tunti-Setup-2.0.1.exe -Algorithm SHA256`

> Builds are hosted on **Hugging Face** (links above) and on the website. This repository contains **no binaries**: only documentation and images.

---

## Install in three steps

1. **Download** `Tunti-Setup-2.0.1.exe` and run it. Windows shows the SmartScreen warning (the app has no paid code-signing certificate): *More info → Run anyway*.
2. **Install** and open Tunti. On first launch it asks for a licence: you get an automatic **7-day trial**, or you activate a code.
3. **Sign in** with your account (email or Google) from the website: Tunti picks up the licence for your plan automatically.

Full guide, requirements and troubleshooting: **[docs/INSTALL-WINDOWS.md](docs/en/INSTALL-WINDOWS.md)** · For the Raspberry: **[docs/INSTALL-RASPBERRY.md](docs/en/INSTALL-RASPBERRY.md)**

---

## What it can do

| Area | Examples |
|---|---|
| **Computer** | opens programs, clicks, types, fills in forms, looks at the screen (permission asked per chat, `Ctrl+Alt+Esc` kill switch) |
| **Files & code** | reads and writes files and whole projects, websites, scripts; keeps a backup before every change |
| **Web** | searches, reads pages, summarises, finds real businesses and contacts (OpenStreetMap) |
| **Content** | texts, captions, AI images, short videos, 3D models, photo → 3D |
| **Unreal Engine** | creates projects, imports models, places objects, horror mazes, packages the game |
| **3D AI office** | an AI CEO (Vera) and 16 agents in 4 departments that really work, with shifts and daily caps |
| **Phone** | reads the screen, opens apps, taps, types, WhatsApp and Instagram (only when you ask) |
| **Voice** | speaks (Kokoro, offline), listens (Whisper), Live mode, "Watch with me" |
| **Memory** | remembers facts you tell it, your habits, and lessons you teach it; unlimited history |
| **Home** | always-on Brain, Face on the desk, cameras and sensors |

---

## The 3D AI office

Give it an order — *"office, find 20 restaurants in Gràcia with no website and draft the messages"* — and the AI CEO splits it across the right agents. They work in parallel, each one writes its own work, and at the end you get a **report** with the actual results.

- **Shifts**: *"work for 8 hours"* → background rounds, one every 30–180 minutes, the chat stays free.
- **Real daily caps** so accounts don't get blocked: **3 posts, 20 follows, 15 likes, 10 DMs per day**, checked before every action.
- **Buttons** on the 3D page: **Pause** (workers leave their desks — cigarette, snack, console), **Back to work**, **Go home** (end of shift).

Guide: **[docs/GUIDE-AI-OFFICE.md](docs/en/GUIDE-AI-OFFICE.md)**

---

## Local models (optional)

Tunti works **without** downloading anything. If you want a brain of your own, **Settings → Local models** has one-click downloads:

| Model | Size | What it does |
|---|---|---|
| **Nemotron 3.5 Bolt E4B** (q4 / iq3) | 4.7 / 3.4 GB | open NVIDIA model (8B total, 4B active, 64K context) |
| **Image projector** (Q8) | 0.5 GB | lets Bolt **see photos**, offline |
| **gemma3:4b** (Ollama) | 3.4 GB | lighter local vision alternative |

Everything can be removed with one click: the installer stays light. RAM requirements: **[docs/LOCAL-MODELS.md](docs/en/LOCAL-MODELS.md)**

---

## Accounts, licence and pricing

- **Trial**: 7 days, one per PC, no card.
- **Plans**: Base and Pro (more devices), managed from the website.
- **Licence**: a signed code (Ed25519). Without one Tunti won't start — a deliberate choice against piracy.
- Payments: Gumroad (Paddle pending approval).

Details: **[docs/ACCOUNT-AND-LICENCES.md](docs/en/ACCOUNT-AND-LICENCES.md)** · Terms of use: **[docs/LICENSE.md](docs/en/LICENSE.md)**

---

## Guides

| Guide | Contents |
|---|---|
| [Install on Windows](docs/en/INSTALL-WINDOWS.md) | requirements, SmartScreen, licence, updates, uninstall |
| [Install on a Raspberry](docs/en/INSTALL-RASPBERRY.md) | tarball, `install.sh`, services, setup portal, the Brain |
| [AI office](docs/en/GUIDE-AI-OFFICE.md) | orders, shifts, caps, buttons, reports |
| [Phone](docs/en/GUIDE-PHONE.md) | web app, QR, phone commands, controlling your phone |
| [Brain and Face](docs/en/GUIDE-BRAIN-AND-FACE.md) | voice, camera, ESP32 screen, away from home |
| [Local models](docs/en/LOCAL-MODELS.md) | Bolt, projector, gemma3, RAM, downloads |
| [FAQ](docs/en/FAQ.md) | common questions and problems |
| [Changelog](docs/en/CHANGELOG.md) | what changed, version by version |

---

## Quick FAQ

**Do I need an API key?** No. Tunti runs on free key-less services. You *can* add your own keys (Gemini, Groq…) under **+ → Connectors**, but it is not required.

**Does it need internet?** For the online AI, yes — they are free services. With the local models downloaded and the bundled fallback engine, Tunti keeps working offline too.

**Where do my data go?** Chats, memory and settings are saved on your PC (`%APPDATA%\Tunti`). To answer, online AI services receive your messages and whatever a job needs: files, photos, parts of the chat and memory, and screenshots when Tunti looks at the screen. Free ones may use them to improve their models, so do not share personal or confidential data. These requests do not go through a server of ours.

**Can I use it on more than one PC?** Base plan is 1 device, Pro is 3.

**Mac or Linux?** Today Windows 10/11 and Raspberry Pi OS. The engine is Node/Electron; other systems are not officially supported.

More answers: **[docs/FAQ.md](docs/en/FAQ.md)**

---

- **Website source**: the pages of <https://tunti.eu> live in [matteo-master/tunti-site](https://github.com/matteo-master/tunti-site) and are deployed automatically by Hostinger on every push.

## Project status

- **Version**: 2.0.1 (31 December 2026), official for Windows; the other systems are in Beta.
- **Updates**: automatic and signed (Hugging Face → website → download server).
- **Bugs and ideas**: open an [issue](https://github.com/matteo-master/tunti/issues) with your version and what happened. Logs are in `%APPDATA%\Tunti\logs` (keys are masked automatically).

---

<p align="center">
  <b>VOLTALUNA</b> · Built in Barcelona · <a href="https://tunti.eu">tunti.eu</a><br>
  <sub>This repository contains documentation, images and download links only: no project source code, no installers.</sub>
</p>

## New in 2.0.1

If a request needs a program that is missing, such as a C++ compiler, Tunti says so and asks before installing it, instead of searching the whole disk. Commands that install a program ask for your yes first, and Stop also closes the programs that were started. Packages added with pip or npm are not covered by this question yet.

## New in 2.0

First official version for Windows. A new ear for voice commands that works on the PC. On suitable PCs Tunti downloads a more capable local AI model by itself in the background (2.15 GB): you can pause it, cancel it or remove it in Settings › Local models. There you also find “Only on this PC”, which switches off the online AIs and services.

## Version 1.9.61

Z-Image and Wan 2.2 can be installed locally in settings on compatible PCs; an optional Wan Q4 model is available. Tested local videos are short (480x480, about one second). The MiniMax M4 Tokenator preset requires your own key and has a limited free allowance.

## Version 1.9.61

Search settings to find an option and open its tab directly.
