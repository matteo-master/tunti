# Installare Tunti sul Raspberry Pi (Tunti Brain)

**Tunti Brain** è il Tunti sempre acceso di casa: si chiama per nome, risponde a voce, vede con la telecamera, comanda i telefoni collegati e fa da ponte per l'app del telefono.

**Requisiti**

| Voce | Minimo | Consigliato |
|---|---|---|
| Scheda | Raspberry Pi 4 (4 GB) | **Raspberry Pi 5 (8 GB)** |
| Sistema | Raspberry Pi OS 64 bit (Bookworm o successivo) | Raspberry Pi OS 64 bit |
| Scheda SD | 16 GB | 32 GB o un SSD USB |
| Rete | Wi-Fi o Ethernet | Ethernet |
| Extra | — | AI Camera (IMX500), microfono USB, cassa Bluetooth |

---

## 1. Scarica il pacchetto

- Dal sito: <https://tunti.freedev.app> → **Scarica**
- Diretto: [`Tunti-Raspberry-1.9.27.tar.gz`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Raspberry-1.9.27.tar.gz)

Impronta: `0FE3E2D85BB93BD4768D124517D3B457707F3B6DA37CE65E1649DC0ECBA72091`

## 2. Copia e scompatta

Dalla tua scrivania al Raspberry (sostituisci `tunti.local` con l'indirizzo del tuo):

```bash
scp Tunti-Raspberry-1.9.27.tar.gz tunti@tunti.local:/tmp/
ssh tunti@tunti.local
tar -xzf /tmp/Tunti-Raspberry-1.9.27.tar.gz -C ~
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

- La voce usa **Kokoro** (offline, voce italiana) oppure la voce neurale Edge, con Piper come riserva.
- Per svegliarlo: dì **«Tunti»** (l'orecchio veloce ascolta la parola, poi parte la trascrizione precisa).
- La telecamera si usa con la AI Camera: *«Tunti, guarda cosa c'è sul tavolo»*.

## Comandi utili

```bash
~/tunti-device/tunti.sh status          # stato dei servizi
~/tunti-device/tunti.sh restart         # riavvia tutto
~/tunti-device/tunti.sh log             # log del device
~/tunti-device/tunti.sh log-core        # log del motore
~/tunti-device/tunti.sh restart-core    # solo il motore
```

La versione installata: `cat ~/tunti-core/VERSION`

## Telefoni collegati al Brain

Collega il telefono via USB al Raspberry (Android con *debug USB* attivo, iPhone con il ponte `mobilerun`), poi dillo a Tunti: *«guarda lo schermo del telefono»*, *«apri WhatsApp e scrivi a Marco»*.

Tutti i comandi sul telefono richiedono che **tu li chieda**: Tunti non manda messaggi da solo.

## Aggiornamenti

Il Brain si aggiorna in due modi:

1. dal PC, nella chat del Brain, chiedendo *«aggiornati»*;
2. a mano: scarica il tar nuovo, scompattalo e riavvia il motore (vedi sopra).

## Problemi comuni

| Sintomo | Cosa fare |
|---|---|
| Il servizio non parte | `~/tunti-device/tunti.sh log-core` e controlla la RAM libera. |
| Non sente «Tunti» | Controlla il microfono USB (`arecord -l`) e il servizio `tunti-device`. |
| La voce non esce | Cassa Bluetooth collegata? `bluetoothctl` → `connect`. |
| Il Raspberry si spegne da solo | Alimentazione insufficiente: usa l'alimentatore ufficiale da 5 V 5 A, non la porta USB del PC. |
| Il portale non si apre | `sudo systemctl status tunti-setup`, poi riprova su `http://<ip>/`. |

---

Torna al **[README](../README.md)** · Altre guide in **[docs/](.)**
