# Tunti Brain y Tunti Face

## Tunti Brain (Raspberry Pi)

El **Brain** es el Tunti siempre encendido:

- **se llama por su nombre**: di «Tunti» y se despierta (oído rápido Whisper tiny, menos de un segundo);
- **responde con voz** por el altavoz (voz Kokoro offline; Edge y Piper como reservas);
- **ve** con la AI Camera: *«Tunti, mira qué hay en la mesa»*;
- **controla los teléfonos** conectados por USB;
- **hace de puente** para la app del teléfono;
- **funciona con el PC apagado**.

Necesitas: Raspberry Pi 5 (8 GB recomendados), micrófono USB, altavoz (vale Bluetooth), AI Camera si quieres visión.
Instalación: [INSTALL-RASPBERRY.md](INSTALL-RASPBERRY.md).

### Comandos del día a día

```bash
~/tunti-device/tunti.sh status       # estado
~/tunti-device/tunti.sh restart      # reiniciar
~/tunti-device/tunti.sh log          # log del dispositivo
~/tunti-device/tunti.sh log-core     # log del motor
```

### Fuera de casa

Se puede llegar al Brain desde fuera de casa (desde el Face y desde el teléfono) mediante un gateway HTTPS privado (Tailscale). No es un servicio público: se queda en tu red personal.

## Tunti Face (pantalla de escritorio)

El **Face** es una pequeña pantalla táctil (ESP32 "Cheap Yellow Display", 4 pulgadas) que vive en el escritorio:

- **núcleo animado** que reacciona a lo que hace Tunti;
- **chat** con teclado en pantalla;
- **STOP grande** para detener un trabajo al instante;
- **Permitir / Denegar** cuando Tunti pide usar el ordenador;
- **cambia solo** entre el PC y el Brain (si el PC está apagado usa el Brain);
- **fuera de casa** habla con el Brain a través del gateway;
- tiene una **AI propia** cuando tanto el PC como el Brain están apagados.

El firmware va incluido en Tunti y se actualiza desde el chat: pide *«actualiza el Face»* y Tunti lo flashea (sin PlatformIO a mano).

---

Vuelve al **[README](../../README.es.md)** · Más guías en **[docs/es](.)**
