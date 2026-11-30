# Tunti Brain and Tunti Face

## Tunti Brain (Raspberry Pi)

The **Brain** is the always-on Tunti:

- **call it by name**: say "Tunti" and it wakes up (fast Whisper tiny ear, under one second);
- **answers by voice** through the speaker (offline Kokoro voice; Edge and Piper as fallbacks);
- **sees** through the AI Camera: *"Tunti, look at what's on the table"*;
- **controls the phones** plugged into it over USB;
- **acts as a bridge** for the phone app;
- **keeps working with the PC off**.

You need: Raspberry Pi 5 (8 GB recommended), a USB microphone, a speaker (Bluetooth works), an AI Camera if you want vision.
Installation: [INSTALL-RASPBERRY.md](INSTALL-RASPBERRY.md).

### Everyday commands

```bash
~/tunti-device/tunti.sh status       # status
~/tunti-device/tunti.sh restart      # restart
~/tunti-device/tunti.sh log          # device log
~/tunti-device/tunti.sh log-core     # engine log
```

### Away from home

The Brain can be reached from the Face and from your phone outside the house through a private HTTPS gateway (Tailscale). It is not a public service: it stays inside your personal network.

## Tunti Face (desk screen)

The **Face** is a small touch screen (ESP32 "Cheap Yellow Display", 4 inch) that lives on your desk:

- an **animated core** that reacts to what Tunti is doing;
- **chat** with an on-screen keyboard;
- a big **STOP** button to kill a job instantly;
- **Allow / Deny** when Tunti asks to use the computer;
- **switches by itself** between the PC and the Brain (if the PC is off it uses the Brain);
- **works away from home** through the gateway;
- has its **own AI** when both the PC and the Brain are off.

The firmware ships with Tunti and updates from the chat: ask *"update the Face"* and Tunti flashes it (no PlatformIO needed by hand).

---

Back to the **[README](../../README.en.md)** · More guides in **[docs/en](.)**
