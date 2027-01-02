# Install Tunti on a Raspberry Pi (Tunti Brain)

**Tunti Brain** is the always-on assistant at home: call it by name, it answers by voice, sees through its camera, controls the phones plugged into it and acts as a bridge for the phone app.

**Requirements**

| Item | Minimum | Recommended |
|---|---|---|
| Board | Raspberry Pi 4 (4 GB) | **Raspberry Pi 5 (8 GB)** |
| OS | Raspberry Pi OS 64-bit (Bookworm or newer) | Raspberry Pi OS 64-bit |
| Storage | 16 GB SD card | 32 GB or a USB SSD |
| Network | Wi-Fi or Ethernet | Ethernet |
| Extras | — | AI Camera (IMX500), USB microphone, Bluetooth speaker |

---

## 1. Install with one command

On the Raspberry (or connected to it with `ssh`), open the terminal and paste:

```bash
curl -fsSL https://tunti.eu/install | sh
```

It always downloads the latest version and checks its fingerprint. On a Raspberry Pi 4 or 5 with at least 4 GB it asks whether to install the complete **Tunti Brain**, with voice, microphone, speaker and camera (about 2 GB): answer **y**. The Raspberry password is asked once. All the details are on [tunti.eu/installa](https://tunti.eu/installa).

Tunti Brain then:

- installs Node 22 into `~/node` (no `sudo` for the app);
- creates `~/tunti-core` with the engine and **user** systemd services: `tunti-core`, `tunti-device`, `tunti-power-log`;
- prepares `~/Tunti` (shared files) and `~/.tunti` (data, chats, memory);
- leaves Tunti listening on port **20300**.

## 2. Guided setup (portal)

On first boot the Brain opens a **setup portal** (`Tunti-Setup-XXXX` hotspot when there is no network, then a page at `http://<brain-ip>/`):

1. **Wi-Fi** (if not already wired)
2. **Bluetooth speaker** (optional: the voice comes out there)
3. **Licence** — required on the Brain too: paste the code or sign in with your account

## 3. Voice and camera

- The voice uses **Kokoro** (offline, Italian voice), Edge neural voices as a first alternative, Piper as a fallback.
- To wake it up, say **"Tunti"** (a fast Whisper ear listens for the word, then the accurate transcription starts).
- The camera works with the AI Camera: *"Tunti, look at what's on the table"*.

## Useful commands

```bash
~/tunti-device/tunti.sh status          # service status
~/tunti-device/tunti.sh restart         # restart everything
~/tunti-device/tunti.sh log             # device log
~/tunti-device/tunti.sh log-core        # engine log
~/tunti-device/tunti.sh restart-core    # engine only
```

Installed version: `cat ~/tunti-core/VERSION`

## Phones plugged into the Brain

Connect the phone to the Raspberry over USB (Android with *USB debugging* on, iPhone through the `mobilerun` bridge), then tell Tunti: *"look at the phone screen"*, *"open WhatsApp and write to Marco"*.

Every phone command requires that **you ask for it**: Tunti never sends messages on its own.

## Updates

Tunti Brain updates **by itself**, only with packages signed by VOLTALUNA. To do it right away, run the installation command again: memory, chats and settings stay.

## Troubleshooting

| Symptom | What to do |
|---|---|
| The service does not start | `~/tunti-device/tunti.sh log-core` and check free RAM. |
| It doesn't hear "Tunti" | Check the USB microphone (`arecord -l`) and the `tunti-device` service. |
| No voice output | Bluetooth speaker connected? `bluetoothctl` → `connect`. |
| The Pi reboots by itself | Insufficient power: use the official 5 V 5 A supply, not a PC USB port. |
| The portal doesn't open | `sudo systemctl status tunti-setup`, then retry `http://<ip>/`. |

---

Back to the **[README](../../README.md)** · More guides in **[docs/en](.)**
