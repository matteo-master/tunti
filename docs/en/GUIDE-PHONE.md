# Tunti on your phone, and your phone controlled by Tunti

There are **two different things** involving a phone:

1. **The Tunti app on your phone** (PWA): a chat that uses the Tunti running on your PC or Brain.
2. **Your phone controlled by Tunti** (Android/iPhone plugged into the Brain): Tunti reads the screen and taps for you.

---

## 1. The Tunti app on your phone (PWA)

Tunti has a built-in web server (port **20300**, off by default). Enable it in *Settings → Phone server*: a **QR code** and an access code appear.

1. Enable the server on the PC (or ask the Brain).
2. Scan the QR code with the phone.
3. Enter the access code.
4. *Add to Home Screen*: it behaves like a real app.

You can **chat** with Tunti, send **photos and files**, **dictate**, and use **Live mode** (talk to it).

> **Security**: the server listens on your local network only. Never expose it to the internet.

## 2. The controlled phone (via the Brain)

Plug the phone into the **Tunti Brain** over USB (Android: *Developer options → USB debugging*, then accept the prompt on the phone. iPhone: the `mobilerun` bridge on the Pi).

Then just ask, for example:

- *"look at the phone screen"* → Tunti reads what is there (texts, buttons, the app in front)
- *"open Instagram and post the photo from the work folder"*
- *"reply to Marco on WhatsApp"*
- *"find a bar on Maps and call it"*

### How it works (and its limits)

- **Look first, act after**: every step is *look → action → check what happened*.
- **Taps by text**: it looks for the button label, not fixed coordinates.
- **Never sends messages on its own**: only what you ask for.
- **No spam**: no follows or likes on accounts you did not name; daily caps (3 posts, 20 follows, 15 likes, 10 DMs).
- **If something fails it says so**, instead of hammering the screen.

### Instagram: what is needed

- The account must be **already set up** on the phone (logged in by hand, onboarding screens completed).
- If Instagram shows *"Set up on a new device"* or asks for location, Tunti stops and tells you: **clear that screen on the phone** and retry.

## 3. The AI office and the phone

In the **AI office**, **Alba** (social media) can use the phone: you prepare the content in the office and she posts it, within the caps. See [GUIDE-AI-OFFICE.md](GUIDE-AI-OFFICE.md).

---

Back to the **[README](../../README.en.md)** · More guides in **[docs/en](.)**
