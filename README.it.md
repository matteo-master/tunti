# Tunti

<p align="center">
  <a href="README.md"><img alt="English" src="https://img.shields.io/badge/EN-English-5eead4?style=flat-square&labelColor=0d1226"></a>
  <a href="README.it.md"><img alt="Italiano" src="https://img.shields.io/badge/IT-Italiano-82f53b?style=flat-square&labelColor=0d1226"></a>
  <a href="README.es.md"><img alt="Español" src="https://img.shields.io/badge/ES-Espa%C3%B1ol-fb7185?style=flat-square&labelColor=0d1226"></a>
</p>

<p align="center">
  <img src="assets/banner.svg" alt="Tunti — l'assistente AI che lavora sul tuo PC" width="100%">
</p>

<p align="center">
  <b>L'assistente AI per Windows e Raspberry Pi che non risponde soltanto: lo fa per te.</b><br>
  Solo AI gratuite, senza chiavi API · sviluppato a Barcellona · VOLTALUNA
</p>

<p align="center">
  <a href="https://tunti.eu"><img alt="Sito" src="https://img.shields.io/badge/sito-tunti.eu-82f53b?style=for-the-badge&labelColor=0d1226"></a>
  <a href="https://huggingface.co/datasets/masterbudz01/tunti"><img alt="Download" src="https://img.shields.io/badge/download-Hugging%20Face-5eead4?style=for-the-badge&labelColor=0d1226"></a>
  <img alt="Versione" src="https://img.shields.io/badge/versione-2.0-a78bfa?style=for-the-badge&labelColor=0d1226">
  <img alt="Piattaforme" src="https://img.shields.io/badge/Windows%2010%2F11%20%C2%B7%20Raspberry%20Pi%205-fb7185?style=for-the-badge&labelColor=0d1226">
</p>

---

## Che cos'è Tunti

**Tunti** è un agente AI per il computer: una chat che, quando le chiedi qualcosa, **agisce davvero**. Apre programmi, usa mouse e tastiera (con il tuo permesso), legge e modifica file, cerca sul web, scrive codice, siti e giochi, crea immagini, video e modelli 3D, lavora in Unreal Engine e guida il PC e il telefono.

Lo stesso motore gira in tre posti:

| Dove | Cos'è |
|---|---|
| **Tunti per PC** | App per Windows 10/11: l'agente completo, con l'**ufficio IA in 3D**. |
| **Tunti Brain** | Il Tunti sempre acceso di casa, su Raspberry Pi 5: si chiama per nome, risponde a voce, vede con la telecamera, comanda i telefoni. |
| **Tunti Face** | Un piccolo schermo touch (ESP32) da scrivania che parla con il PC e con il Brain. |

C'è anche l'**app del telefono** (una PWA servita dal PC o dal Brain) e una **chiavetta USB** per la demo e l'installazione offline.

> **Nessun costo nascosto.** Tunti usa una catena di AI **gratuite e senza chiavi** (Kilo, MiniCPM, Pollinations…), con un motore locale di riserva sempre incluso. Nessun account AI, nessuna carta, nessun credito.

---

## Scarica

| Cosa | File | Note |
|---|---|---|
| **Tunti per PC** | [`Tunti-Setup-2.0.1.exe`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Setup-2.0.1.exe) | Windows 10/11 a 64 bit · **1,73 GB** (include il motore offline) |
| **Tunti Brain** | [`Tunti-Raspberry-2.0.1.tar.gz`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Raspberry-2.0.1.tar.gz) | Raspberry Pi 5 · Raspberry Pi OS 64 bit |
| Aggiornamenti | [`update.json`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/update.json) | Feed firmato: Tunti si aggiorna da solo |

Impronte della versione **2.0.1**:

```
Tunti-Setup-2.0.1.exe        SHA-256  CD26047FECA24678067312083B9757DD8182457FDAAC5CEC689993B1E8F78808
Tunti-Raspberry-2.0.1.tar.gz SHA-256  570DF44E9448B239DACC9C5D3FF09B316BBDBC327811058BB517BF3420954995
```

Su Windows, per verificare: `Get-FileHash .\Tunti-Setup-2.0.1.exe -Algorithm SHA256`

> I file stanno su **Hugging Face** (link sopra) e sul sito. In questa repository **non ci sono binari**: solo documentazione e immagini.

---

## Installazione in tre passi

1. **Scarica** `Tunti-Setup-2.0.1.exe` e aprilo. Windows mostra l'avviso SmartScreen (l'app non ha un certificato a pagamento): *Ulteriori informazioni → Esegui comunque*.
2. **Installa** e apri Tunti. Al primo avvio chiede la licenza: hai **7 giorni di prova** automatici, oppure attivi un codice.
3. **Accedi** con il tuo account (email o Google) dal sito: Tunti prende da solo la licenza del tuo piano.

Guida completa, requisiti e problemi comuni: **[docs/it/INSTALL-WINDOWS.md](docs/it/INSTALL-WINDOWS.md)** · Per il Raspberry: **[docs/it/INSTALL-RASPBERRY.md](docs/it/INSTALL-RASPBERRY.md)**

---

## Com'è fatto

<p align="center">
  <img src="assets/ufficio-3d.png" alt="L'ufficio IA in 3D di Tunti" width="49%">
  <img src="assets/ufficio-pausa.png" alt="I lavoratori in pausa: sigaretta, merenda e console" width="49%">
</p>
<p align="center">
  <sub><b>A sinistra</b>: l'ufficio IA in 3D con i 16 agenti e la CEO Vera. <b>A destra</b>: la pausa — si esce dalla scrivania, si va a fumare, a fare merenda e alla console.</sub>
</p>

<p align="center">
  <sub><b>Impostazioni → Local models</b>: i modelli opzionali si scaricano con un bottone e si rimuovono con un clic. L'installer resta leggero.</sub>
</p>

---

## Cosa sa fare

| Area | Esempi |
|---|---|
| **Computer** | apre programmi, clicca, scrive, compila moduli, guarda lo schermo (permesso per ogni chat, freno `Ctrl+Alt+Esc`) |
| **File e codice** | legge e scrive file e progetti interi, siti, script; copia di sicurezza prima di ogni modifica |
| **Web** | cerca, legge pagine, riassume, trova aziende e contatti veri (OpenStreetMap) |
| **Contenuti** | testi, caption, immagini AI, video brevi, modelli 3D, foto → 3D |
| **Unreal Engine** | crea progetti, importa modelli, posiziona oggetti, labirinti horror, esporta il gioco |
| **Ufficio IA in 3D** | una CEO AI (Vera) e 16 agenti in 4 reparti che lavorano davvero, con turni e tetti giornalieri |
| **Telefono** | legge lo schermo, apre app, tocca, scrive, WhatsApp e Instagram (solo quando glielo chiedi) |
| **Voce** | parla (Kokoro, offline), ascolta (Whisper), modalità Live, "Guarda con me" |
| **Memoria** | ricorda i fatti che gli dici, le tue abitudini e le lezioni che gli insegni; storico infinito |
| **Casa** | Brain sempre acceso, Face sulla scrivania, telecamere e sensori |

---

## L'ufficio IA in 3D

Dai un ordine — *«ufficio: trova 20 ristoranti a Gràcia senza sito e prepara i messaggi»* — e la CEO AI lo divide tra gli agenti giusti. Lavorano in parallelo, ognuno scrive il suo lavoro, e alla fine trovi un **rapporto** con i risultati veri.

- **Turni**: *«lavorate per 8 ore»* → giri in background, uno ogni 30–180 minuti, la chat resta libera.
- **Tetti giornalieri veri** per non farsi bloccare gli account: **3 post, 20 follow, 15 like, 10 messaggi al giorno**, controllati prima di ogni azione.
- **Bottoni** nella pagina 3D: **Pausa** (i lavoratori lasciano la scrivania), **Al lavoro**, **A casa** (fine turno).

Guida: **[docs/it/GUIDE-AI-OFFICE.md](docs/it/GUIDE-AI-OFFICE.md)**

---

## Modelli locali (opzionali)

Tunti funziona **senza** scaricare niente. Se vuoi un cervello tuo, in **Impostazioni → Local models** trovi un bottone per ogni modello:

| Modello | Peso | Cosa fa |
|---|---|---|
| **Nemotron 3.5 Bolt E4B** (q4 / iq3) | 4,7 / 3,4 GB | modello aperto NVIDIA (8B totali, 4B attivi, 64K di contesto) |
| **Projector immagini** (Q8) | 0,5 GB | fa **vedere le foto** a Bolt, offline |
| **gemma3:4b** (Ollama) | 3,4 GB | visione locale alternativa, più leggera |

Si cancella tutto con un clic: l'installer resta leggero. Requisiti di RAM: **[docs/it/LOCAL-MODELS.md](docs/it/LOCAL-MODELS.md)**

---

## Account, licenza e prezzi

- **Prova**: 7 giorni, una per PC, senza carta.
- **Piani**: Base e Pro (più dispositivi), gestiti dal sito.
- **Licenza**: un codice firmato (Ed25519). Senza licenza Tunti non parte: è una scelta contro le copie pirata.
- Pagamenti: Gumroad (Paddle in approvazione).

Dettagli: **[docs/it/ACCOUNT-AND-LICENCES.md](docs/it/ACCOUNT-AND-LICENCES.md)** · Contratto d'uso: **[docs/LICENSE.md](docs/LICENSE.md)**

---

## Guide

| Guida | Contenuto |
|---|---|
| [Installazione su Windows](docs/it/INSTALL-WINDOWS.md) | requisiti, SmartScreen, licenza, aggiornamenti, disinstallazione |
| [Installazione sul Raspberry](docs/it/INSTALL-RASPBERRY.md) | tar, `install.sh`, servizi, portale di configurazione, Brain |
| [Ufficio IA](docs/it/GUIDE-AI-OFFICE.md) | ordini, turni, tetti, bottoni, rapporti |
| [Telefono](docs/it/GUIDE-PHONE.md) | app web, QR, comandi dal telefono, controllo del telefono |
| [Brain e Face](docs/it/GUIDE-BRAIN-AND-FACE.md) | voce, telecamera, schermo ESP32, fuori casa |
| [Modelli locali](docs/it/LOCAL-MODELS.md) | Bolt, projector, gemma3, RAM, download |
| [FAQ](docs/it/FAQ.md) | domande frequenti e problemi comuni |
| [Novità](docs/it/CHANGELOG.md) | cosa è cambiato, versione per versione |

Le stesse guide sono disponibili in **[inglese](docs/en/)** e in **[spagnolo](docs/es/)**.

---

## Domande frequenti (breve)

**Serve una chiave API?** No. Tunti funziona con servizi gratuiti senza chiave. Se vuoi puoi collegare le tue (Gemini, Groq…) da **+ → Connettori**, ma non è necessario.

**Serve internet?** Per le AI online sì: sono servizi gratuiti. Con i modelli locali scaricati e il motore di riserva incluso, Tunti continua a funzionare anche offline.

**I miei dati vanno da qualche parte?** Restano sul tuo PC (`%APPDATA%\Tunti`). Le AI gratuite ricevono solo il testo della richiesta, come qualsiasi chat online. Nessun server nostro in mezzo.

**Posso usarlo su più PC?** Il piano Base è 1 dispositivo, il Pro 3.

**Funziona su Mac o Linux?** Oggi Windows 10/11 e Raspberry Pi OS. Il motore è Node/Electron: altri sistemi non sono supportati ufficialmente.

Altre risposte: **[docs/it/FAQ.md](docs/it/FAQ.md)**

---

- **Sorgente del sito**: le pagine di <https://tunti.eu> stanno in [matteo-master/tunti-site](https://github.com/matteo-master/tunti-site) e vengono pubblicate da Hostinger a ogni push.

## Stato del progetto

- **Versione**: 2.0.1 (31 dicembre 2026), ufficiale per Windows; gli altri sistemi sono in Beta.
- **Aggiornamenti**: automatici e firmati (Hugging Face → sito → download server).
- **Bug e proposte**: apri una [issue](https://github.com/matteo-master/tunti/issues) con la versione e cosa è successo. I log sono in `%APPDATA%\Tunti\logs` (le chiavi sono mascherate da sole).

---

<p align="center">
  <b>VOLTALUNA</b> · Sviluppato a Barcellona · <a href="https://tunti.eu">tunti.eu</a><br>
  <sub>Questa repository contiene solo documentazione, immagini e link: nessun codice del progetto, nessun installer.</sub>
</p>

## Novità della 2.0.1

Se una richiesta ha bisogno di un programma che manca, come un compilatore C++, Tunti lo dice e chiede prima di installarlo, invece di cercare in tutto il disco. I comandi che installano un programma chiedono prima il tuo sì, e Ferma chiude anche i programmi avviati. I pacchetti aggiunti con pip o npm non passano ancora da questa domanda.

## Novità 2.0

Prima versione ufficiale per Windows. Orecchio nuovo per i comandi a voce, che lavora sul PC. Sui PC adatti Tunti scarica da solo, in sottofondo, un modello AI locale più capace (2,15 GB): si può mettere in pausa, annullare o togliere in Impostazioni › Modelli locali. Lì c'è anche «Solo su questo PC», che spegne le AI e i servizi online.

## Novita 1.9.61

Z-Image e Wan 2.2 si possono installare localmente dalle impostazioni su PC compatibili; e disponibile anche Wan Q4. Nei test i video locali sono brevi (480x480, circa un secondo). MiniMax M4 e disponibile come preset Tokenator con chiave personale e quota gratuita limitata.

## Novita 1.9.61

La ricerca nelle impostazioni trova le opzioni e apre la scheda corretta.
