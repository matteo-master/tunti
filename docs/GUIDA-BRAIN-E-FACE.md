# Tunti Brain e Tunti Face

## Tunti Brain (Raspberry Pi)

Il **Brain** è Tunti sempre acceso:

- **si chiama per nome**: dì «Tunti» e si sveglia (orecchio veloce Whisper tiny, meno di un secondo);
- **risponde a voce** sulla cassa (Kokoro offline, voce italiana; Edge e Piper come riserve);
- **vede** con la AI Camera: *«Tunti, guarda cosa c'è sul tavolo»*;
- **comanda i telefoni** collegati via USB;
- **fa da ponte** per l'app del telefono;
- **funziona anche a PC spento**.

Cosa serve: Raspberry Pi 5 (8 GB consigliati), microfono USB, cassa (anche Bluetooth), AI Camera se la vuoi.
Installazione: [INSTALL-RASPBERRY.md](INSTALL-RASPBERRY.md).

### Comandi di tutti i giorni

```bash
~/tunti-device/tunti.sh status       # stato
~/tunti-device/tunti.sh restart      # riavvia
~/tunti-device/tunti.sh log          # log del device
~/tunti-device/tunti.sh log-core     # log del motore
```

### Fuori casa

Il Brain può essere raggiunto fuori casa dal Face e dal telefono, attraverso un gateway HTTPS privato (Tailscale). Non è un servizio pubblico: resta nella tua rete personale.

## Tunti Face (schermo da scrivania)

Il **Face** è un piccolo schermo touch (ESP32 "Cheap Yellow Display" da 4 pollici) che vive sulla scrivania:

- **nucleo animato** che reagisce a quello che fa Tunti;
- **chat** con tastiera su schermo;
- **STOP grande** per fermare subito un lavoro;
- **Consenti / Nega** quando Tunti chiede di usare il computer;
- **passa da solo** tra PC e Brain: se il PC è spento usa il Brain;
- **fuori casa** parla con il Brain attraverso il gateway;
- **AI propria** quando sia PC sia Brain sono spenti.

Il firmware è incluso in Tunti e si aggiorna dalla chat: chiedi *«aggiorna il Face»* e Tunti lo flasha (non serve PlatformIO a mano).

---

Torna al **[README](../README.md)** · Altre guide in **[docs/](.)**
