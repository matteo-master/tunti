# Installare Tunti sul Raspberry Pi (Tunti Brain)

**Tunti Brain** è il Tunti sempre acceso di casa: si chiama per nome, risponde a voce, vede con la telecamera, comanda i telefoni collegati e fa da ponte per l'app del telefono.

**Requisiti**

| Voce | Minimo | Consigliato |
|---|---|---|
| Scheda | Raspberry Pi 4 (4 GB) | **Raspberry Pi 5 (8 GB)** |
| Sistema | Raspberry Pi OS 64 bit (Bookworm o successivo) | Raspberry Pi OS 64 bit |
| Memoria di massa | scheda SD da 16 GB | 32 GB o un SSD USB |
| Rete | Wi-Fi o Ethernet | Ethernet |
| Extra | — | AI Camera (IMX500), microfono USB, cassa Bluetooth |

---

## 1. Scarica il pacchetto

- Dal sito: <https://tunti.freedev.app> → **Download**
- Diretto: [`Tunti-Raspberry-1.9.29.tar.gz`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Raspberry-1.9.29.tar.gz)

Impronta: `3BFA7C926F9A4D006DB0748E2712B14F3086D4AD066B532799D157D9FA9A4177`

## 2. Copia e scompatta

Dal tuo computer al Pi (sostituisci `tunti.local` con il tuo indirizzo):

```bash
scp Tunti-Raspberry-1.9.29.tar.gz tunti@tunti.local:/tmp/
ssh tunti@tunti.local
tar -xzf /tmp/Tunti-Raspberry-1.9.29.tar.gz -C ~
```

## 3. Installa

```bash
cd ~/tunti-raspberry
./install.sh
```

Lo script:

- installa Node 22 in `~/node` (niente `sudo` per l'app);
- crea `~/tunti-core` con il motore e i servizi systemd **utente**: `tunti-core`, `tunti-device`, `tunti-power-log`;
- prepara `~/Tunti` (file condivisi) e `~/.tunti` (dati, chat, memoria);
- lascia Tunti in ascolto sulla porta **20300**.

## 4. Configurazione guidata (portale)

Al primo avvio il Brain apre un **portale di configurazione** (hotspot `Tunti-Setup-XXXX` se non c'è rete, poi pagina su `http://<ip-del-brain>/`):

1. **Wi-Fi** (se non è già collegato via cavo)
2. **Cassa Bluetooth** (facoltativo: la voce esce lì)
3. **Licenza** — obbligatoria anche sul Brain: incolla il codice o accedi con il tuo account

## 5. Voce e telecamera

- La voce usa **Kokoro** (offline, voce italiana), con le voci neurali Edge come prima alternativa e Piper come riserva.
- Per svegliarlo dì **«Tunti»** (un orecchio veloce ascolta la parola, poi parte la trascrizione precisa).
- La telecamera si usa con la AI Camera: *«Tunti, guarda cosa c'è sul tavolo»*.

## Comandi utili

```bash
~/tunti-device/tunti.sh status          # stato dei servizi
~/tunti-device/tunti.sh restart         # riavvia tutto
~/tunti-device/tunti.sh log             # log del device
~/tunti-device/tunti.sh log-core        # log del motore
~/tunti-device/tunti.sh restart-core    # solo il motore
```

Versione installata: `cat ~/tunti-core/VERSION`

## Telefoni collegati al Brain

Collega il telefono al Raspberry via USB (Android con *debug USB* attivo, iPhone con il ponte `mobilerun`), poi chiedi a Tunti: *«guarda lo schermo del telefono»*, *«apri WhatsApp e scrivi a Marco»*.

Ogni comando sul telefono richiede che **tu lo chieda**: Tunti non manda messaggi da solo.

## Aggiornamenti

Due strade:

1. dalla chat del PC collegata al Brain: *«aggiornati»*;
2. a mano: scarica il tar nuovo, scompattalo e riavvia il motore (vedi sopra).

## Problemi comuni

| Sintomo | Cosa fare |
|---|---|
| Il servizio non parte | `~/tunti-device/tunti.sh log-core` e controlla la RAM libera. |
| Non sente «Tunti» | Controlla il microfono USB (`arecord -l`) e il servizio `tunti-device`. |
| La voce non esce | Cassa Bluetooth collegata? `bluetoothctl` → `connect`. |
| Il Raspberry si riavvia da solo | Alimentazione insufficiente: usa l'alimentatore ufficiale da 5 V 5 A, non una porta USB del PC. |
| Il portale non si apre | `sudo systemctl status tunti-setup`, poi riprova su `http://<ip>/`. |

---

Torna al **[README](../../README.it.md)** · Altre guide in **[docs/it](.)**
