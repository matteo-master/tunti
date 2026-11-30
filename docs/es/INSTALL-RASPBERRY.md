# Instalar Tunti en la Raspberry Pi (Tunti Brain)

**Tunti Brain** es el Tunti siempre encendido de casa: lo llamas por su nombre, responde con voz, ve con la cámara, controla los teléfonos conectados y hace de puente para la app del teléfono.

**Requisitos**

| Elemento | Mínimo | Recomendado |
|---|---|---|
| Placa | Raspberry Pi 4 (4 GB) | **Raspberry Pi 5 (8 GB)** |
| Sistema | Raspberry Pi OS 64 bits (Bookworm o posterior) | Raspberry Pi OS 64 bits |
| Almacenamiento | tarjeta SD de 16 GB | 32 GB o un SSD USB |
| Red | Wi-Fi o Ethernet | Ethernet |
| Extras | — | AI Camera (IMX500), micrófono USB, altavoz Bluetooth |

---

## 1. Descarga el paquete

- Desde la web: <https://tunti.freedev.app> → **Descargar**
- Directo: [`Tunti-Raspberry-1.9.28.tar.gz`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Raspberry-1.9.28.tar.gz)

Huella: `3E4EDDB4ABEFB890C47429A6FBC4F89B7345DD6270DB83A61E2EDDB75CFE74A2`

## 2. Copia y descomprime

De tu ordenador a la Pi (sustituye `tunti.local` por tu dirección):

```bash
scp Tunti-Raspberry-1.9.28.tar.gz tunti@tunti.local:/tmp/
ssh tunti@tunti.local
tar -xzf /tmp/Tunti-Raspberry-1.9.28.tar.gz -C ~
```

## 3. Instala

```bash
cd ~/tunti-raspberry
./install.sh
```

El script:

- instala Node 22 en `~/node` (sin `sudo` para la app);
- crea `~/tunti-core` con el motor y los servicios systemd **de usuario**: `tunti-core`, `tunti-device`, `tunti-power-log`;
- prepara `~/Tunti` (archivos compartidos) y `~/.tunti` (datos, chats, memoria);
- deja Tunti escuchando en el puerto **20300**.

## 4. Configuración guiada (portal)

Al primer arranque el Brain abre un **portal de configuración** (hotspot `Tunti-Setup-XXXX` si no hay red, luego página en `http://<ip-de-la-brain>/`):

1. **Wi-Fi** (si no está ya por cable)
2. **Altavoz Bluetooth** (opcional: la voz sale por ahí)
3. **Licencia** — obligatoria también en el Brain: pega el código o entra con tu cuenta

## 5. Voz y cámara

- La voz usa **Kokoro** (offline, voz italiana), con las voces neuronales Edge como primera alternativa y Piper como reserva.
- Para despertarlo di **«Tunti»** (un oído rápido escucha la palabra, luego empieza la transcripción precisa).
- La cámara funciona con la AI Camera: *«Tunti, mira qué hay en la mesa»*.

## Comandos útiles

```bash
~/tunti-device/tunti.sh status          # estado de los servicios
~/tunti-device/tunti.sh restart         # reinicia todo
~/tunti-device/tunti.sh log             # log del dispositivo
~/tunti-device/tunti.sh log-core        # log del motor
~/tunti-device/tunti.sh restart-core    # solo el motor
```

Versión instalada: `cat ~/tunti-core/VERSION`

## Teléfonos conectados al Brain

Conecta el teléfono a la Raspberry por USB (Android con *depuración USB* activa, iPhone con el puente `mobilerun`), luego pídele a Tunti: *«mira la pantalla del teléfono»*, *«abre WhatsApp y escribe a Marco»*.

Cada comando en el teléfono requiere que **tú lo pidas**: Tunti no envía mensajes por su cuenta.

## Actualizaciones

Dos caminos:

1. desde el chat del PC conectado al Brain: *«actualízate»*;
2. a mano: descarga el tar nuevo, descomprímelo y reinicia el motor (ver arriba).

## Problemas habituales

| Síntoma | Qué hacer |
|---|---|
| El servicio no arranca | `~/tunti-device/tunti.sh log-core` y comprueba la RAM libre. |
| No oye «Tunti» | Comprueba el micrófono USB (`arecord -l`) y el servicio `tunti-device`. |
| No sale la voz | ¿Altavoz Bluetooth conectado? `bluetoothctl` → `connect`. |
| La Raspberry se reinicia sola | Alimentación insuficiente: usa el alimentador oficial de 5 V 5 A, no un puerto USB del PC. |
| El portal no se abre | `sudo systemctl status tunti-setup`, luego reintenta `http://<ip>/`. |

---

Vuelve al **[README](../../README.es.md)** · Más guías en **[docs/es](.)**
