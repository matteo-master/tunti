# Install Tunti on Windows

**Requirements**

| Item | Minimum | Recommended |
|---|---|---|
| OS | Windows 10 64-bit | Windows 11 64-bit |
| Memory | 8 GB | 16 GB |
| Disk | 2.5 GB free | 5 GB (local models are optional) |
| Network | needed for the online AI | — |
| GPU | any | a GPU helps the local models |

---

## 1. Download

- From the website: <https://tunti.freedev.app> → **Download**
- Or directly: [`Tunti-Setup-1.9.29.exe`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Setup-1.9.29.exe) (1.69 GB)

Check the hash (optional but recommended):

```powershell
Get-FileHash .\Tunti-Setup-1.9.29.exe -Algorithm SHA256
# D182E2ACED1C6477669856D5E548B32D5D4D50D3A404420F139FDAB7FEAF8101
```

## 2. Install

1. Double-click the installer.
2. Windows shows **SmartScreen** ("Windows protected your PC"): Tunti has no paid code-signing certificate, so this is expected. Click **More info → Run anyway**.
3. Installation is silent and quick (~1 minute). Tunti installs into `%LOCALAPPDATA%\Programs\Tunti` (no administrator needed).
4. It opens automatically when done. If not, look for **Tunti** in the Start menu.

> Installing never deletes your chats: user data lives in `%APPDATA%\Tunti` and survives upgrades.

## 3. Licence

On first launch Tunti asks for a licence:

- **Trial**: 7 days, one per PC, no card. Click *Try for free*.
- **Code**: paste the code you received.
- **Account**: sign in with email or Google and Tunti fetches the licence for your plan.

Without a licence the app does not start — a deliberate choice against piracy.

## 4. First five minutes

1. **Name and language**: *Settings → General* — pick the language and how you want to be called.
2. **Microphone and speakers** (optional): needed for dictation and Live mode.
3. **Try an order**: *"open Notepad and write my shopping list"*, or *"find 10 gyms in Barcelona with an outdated website"*.
4. **Computer control** is **off** by default. To let Tunti actually click, enable it under *Settings → Computer control*: it asks permission for every chat, and `Ctrl+Alt+Esc` (or moving the mouse to the top-left corner) stops it instantly.

## Updates

Tunti updates **itself**: it checks the signed version on Hugging Face, asks whether to install, downloads it, verifies sha512 and the signature, then restarts. Nothing for you to do.

To check manually: *Settings → Updates*.

## Uninstall

*Windows Settings → Apps → Tunti → Uninstall.* Your data stays in `%APPDATA%\Tunti`; delete it by hand only if you want a clean start (copy the `chats` folder first).

---

## Troubleshooting

| Symptom | What to do |
|---|---|
| SmartScreen blocks the installer | *More info → Run anyway* (no signing certificate). |
| "Tunti needs a licence" | Start the free trial or paste your code; if you have an account, sign in from the website. |
| Answers are slow | Free AI services have queues and cooldowns (Pollinations ~30 s). Tunti automatically moves to the next service. |
| A turn looks stuck | Press **Stop**: since 1.9.19 it stops immediately. If that is not enough, restart Tunti — the history is preserved. |
| Computer control does not click | Check the switch in Settings and that you granted permission to the chat. |
| Disk full / install fails | You need ~2.5 GB free: the installer bundles a 1.1 GB offline engine. |
| You need logs for a report | `%APPDATA%\Tunti\logs\tunti-YYYY-MM-DD.log` (keys are masked). |

---

Back to the **[README](../../README.en.md)** · More guides in **[docs/en](.)**
