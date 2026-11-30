# Tunti

<p align="center">
  <img src="assets/banner.svg" alt="Tunti — l'assistente AI che lavora sul tuo PC" width="100%">
</p>

<p align="center">
  <b>L'assistente AI per Windows e Raspberry Pi che non risponde soltanto: lo fa per te.</b><br>
  Solo AI gratuite, senza chiavi e senza abbonamenti obbligatori · sviluppo a Barcellona · VOLTALUNA
</p>

<p align="center">
  <a href="https://tunti.freedev.app"><img alt="Sito" src="https://img.shields.io/badge/sito-tunti.freedev.app-82f53b?style=for-the-badge&labelColor=0d1226"></a>
  <a href="https://huggingface.co/datasets/masterbudz01/tunti"><img alt="Download" src="https://img.shields.io/badge/download-Hugging%20Face-5eead4?style=for-the-badge&labelColor=0d1226"></a>
  <img alt="Versione" src="https://img.shields.io/badge/versione-1.9.27%20Beta-a78bfa?style=for-the-badge&labelColor=0d1226">
  <img alt="Piattaforme" src="https://img.shields.io/badge/Windows%2010%2F11%20%C2%B7%20Raspberry%20Pi%205-fb7185?style=for-the-badge&labelColor=0d1226">
</p>

---

## Che cos'è Tunti

**Tunti** è un agente AI per il computer: una chat che, quando le chiedi qualcosa, **agisce davvero**. Apre programmi, usa mouse e tastiera (con il tuo permesso), scrive e modifica file, cerca sul web, scrive codice, siti e giochi, crea immagini, video e modelli 3D, lavora in Unreal Engine, guida il PC e il telefono.

Lo stesso motore gira in tre posti:

| Dove | Cos'è |
|---|---|
| **Tunti per PC** | App per Windows 10/11: agente completo, con l'**ufficio IA in 3D**. |
| **Tunti Brain** | Il Tunti sempre acceso di casa, su Raspberry Pi 5: si chiama per nome, risponde a voce, vede con la telecamera, comanda i telefoni. |
| **Tunti Face** | Schermo touch da scrivania (ESP32) che parla con PC e Brain. |

C'è anche l'**app del telefono** (PWA servita dal PC o dal Brain) e una **chiavetta USB** per la demo e l'installazione senza internet.

> **Nessun costo nascosto.** Tunti usa una catena di AI **gratuite e senza chiavi** (Kilo, MiniCPM, Pollinations…), con un motore locale di riserva sempre incluso. Non serve nessun account AI, nessuna carta, nessun credito.

---

## Scarica

| Cosa | File | Note |
|---|---|---|
| **Tunti per PC** | [`Tunti-Setup-1.9.27.exe`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Setup-1.9.27.exe) | Windows 10/11 a 64 bit · **1,69 GB** (contiene il motore offline) |
| **Tunti Brain** | [`Tunti-Raspberry-1.9.27.tar.gz`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Raspberry-1.9.27.tar.gz) | Raspberry Pi 5 · Raspberry Pi OS 64 bit |
| Aggiornamenti | [`update.json`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/update.json) | Firmato: Tunti si aggiorna da solo |

Impronte della versione **1.9.27** (controllale dopo il download):

```
Tunti-Setup-1.9.27.exe       SHA-256  DDB54423EC309246492D9F64CC1621960CB9EB67F0416B2445A37A5FD1576805
Tunti-Raspberry-1.9.27.tar.gz SHA-256  0FE3E2D85BB93BD4768D124517D3B457707F3B6DA37CE65E1649DC0ECBA72091
```

Sul PC, per verificare: `Get-FileHash .\Tunti-Setup-1.9.27.exe -Algorithm SHA256`

> I file stanno su **Hugging Face** (link sopra) e sul sito. In questa repository **non ci sono binari**: solo documentazione e immagini.

---

## Installazione in 3 passi

1. **Scarica** `Tunti-Setup-1.9.27.exe` e aprilo. Windows mostrerà l'avviso SmartScreen (l'app non ha un certificato a pagamento): *Ulteriori informazioni → Esegui comunque*.
2. **Installa** e apri Tunti. Al primo avvio mette la sua icona nella barra delle applicazioni e **chiede la licenza**: hai **7 giorni di prova** automatici, oppure attiva un codice.
3. **Accedi** con il tuo account (e-mail o Google) dal sito: Tunti prende da solo il codice del tuo piano.

Guida completa, requisiti e problemi comuni: **[docs/INSTALL-WINDOWS.md](docs/INSTALL-WINDOWS.md)** · Per il Raspberry: **[docs/INSTALL-RASPBERRY.md](docs/INSTALL-RASPBERRY.md)**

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
  <img src="assets/impostazioni-modelli.png" alt="Impostazioni → Local models" width="76%">
</p>
<p align="center">
  <sub><b>Impostazioni → Local models</b>: i modelli opzionali si scaricano con un bottone e si rimuovono con un clic. L'installer resta leggero.</sub>
</p>

---

## Cosa sa fare

| Area | Esempi |
|---|---|
| **Computer** | apre programmi, clicca, scrive, compila moduli, guarda lo schermo (permesso per ogni chat, freno `Ctrl+Alt+Esc`) |
| **File e codice** | legge e scrive file, progetti interi, siti web, script; copia di sicurezza prima di ogni modifica |
| **Web** | cerca, legge pagine, riassume, trova aziende e contatti reali (OpenStreetMap) |
| **Contenuti** | testi, caption, immagini AI, video brevi, modelli 3D, foto → 3D |
| **Unreal Engine** | crea progetti, importa modelli, posiziona oggetti, labirinti horror, packaging del gioco |
| **Ufficio IA in 3D** | una CEO AI (Vera) e 16 agenti in 4 reparti che lavorano davvero, con turni e tetti giornalieri |
| **Telefono** | legge lo schermo, apre app, tocca, scrive, WhatsApp e Instagram (solo quando glielo chiedi) |
| **Voce** | parla (Kokoro, offline), ascolta (Whisper), modalità Live, "Guarda con me" |
| **Memoria** | ricorda i fatti che gli dici, le tue abitudini e le lezioni che gli insegni; storico infinito |
| **Casa** | Brain sempre acceso, Face sulla scrivania, telecamere e sensori |

---

## L'ufficio IA in 3D

Dai un ordine — *«ufficio, trova 20 ristoranti a Gràcia senza sito e prepara i messaggi»* — e la CEO AI lo divide tra gli agenti giusti. Lavorano in parallelo, ognuno scrive il suo lavoro, e alla fine trovi un **rapporto** con i risultati.

- **Turni**: *«mettetevi al lavoro per 8 ore»* → gironi di lavoro in background, un giro ogni 30–180 minuti, la chat resta libera.
- **Tetti veri** per non farsi bloccare gli account: **3 post, 20 follow, 15 like, 10 messaggi al giorno**, controllati prima di ogni azione.
- **Bottoni** nella pagina 3D: **Pausa** (i lavoratori escono dalla scrivania, sigaretta e console), **Al lavoro**, **A casa** (fine turno).

Guida: **[docs/GUIDA-UFFICIO-IA.md](docs/GUIDA-UFFICIO-IA.md)**

---

## Modelli locali (opzionali)

Tunti funziona **senza** scaricare niente. Se vuoi un cervello suo, in **Impostazioni → Local models** trovi i bottoni per scaricare, a richiesta:

| Modello | Peso | Cosa fa |
|---|---|---|
| **Nemotron 3.5 Bolt E4B** (q4 / iq3) | 4,7 / 3,4 GB | modello aperto NVIDIA (8B, 4B attivi, 64K di contesto) |
| **Projector immagini** (Q8) | 0,5 GB | fa **vedere le foto** a Bolt, offline |
| **gemma3:4b** (Ollama) | 3,4 GB | visione locale alternativa, più leggera |

Tutto si cancella con un clic: l'installer resta leggero. Dettagli e requisiti di RAM: **[docs/MODELLI-LOCALI.md](docs/MODELLI-LOCALI.md)**

---

## Account, licenza e prezzi

- **Prova**: 7 giorni, una per PC, senza carta.
- **Piani**: Base e Pro (più dispositivi), gestiti dal sito.
- **Licenza**: codice firmato (Ed25519). Senza licenza Tunti non parte: è una scelta, per evitare copie pirata.
- Pagamenti: Gumroad (Paddle in approvazione).

Dettagli: **[docs/ACCOUNT-E-LICENZE.md](docs/ACCOUNT-E-LICENZE.md)** · Contratto d'uso: **[docs/LICENSE.md](docs/LICENSE.md)**

---

## Guide

| Guida | Contenuto |
|---|---|
| [Installazione su Windows](docs/INSTALL-WINDOWS.md) | requisiti, SmartScreen, licenza, aggiornamenti, disinstallazione |
| [Installazione sul Raspberry](docs/INSTALL-RASPBERRY.md) | tar, `install.sh`, servizi, portale di configurazione, Brain |
| [Ufficio IA](docs/GUIDA-UFFICIO-IA.md) | ordini, turni, tetti, bottoni, rapporti |
| [Telefono](docs/GUIDA-TELEFONO.md) | app web, QR, comandi dal telefono, controllo del telefono |
| [Brain e Face](docs/GUIDA-BRAIN-E-FACE.md) | voce, telecamera, schermo ESP32, fuori casa |
| [Modelli locali](docs/MODELLI-LOCALI.md) | Bolt, projector, gemma3, RAM, download |
| [FAQ](docs/FAQ.md) | domande frequenti e problemi comuni |
| [Novità](docs/CHANGELOG.md) | cosa è cambiato, versione per versione |

---

## Domande frequenti (breve)

**Serve una chiave API?** No. Tunti funziona con servizi gratuiti senza chiave; se vuoi puoi collegare le tue (Gemini, Groq…) da **+ → Connettori**, ma non è necessario.

**Serve internet?** Per le AI sì (sono online e gratuite). Con i modelli locali scaricati e il motore di riserva incluso, Tunti continua a funzionare anche offline.

**I miei dati vanno da qualche parte?** Restano sul tuo PC (`%APPDATA%\Tunti`). Le AI gratuite ricevono solo il testo della richiesta, come qualsiasi chat online. Nessun server nostro in mezzo.

**Posso usarlo su più PC?** Il piano Base è 1 dispositivo, il Pro 3.

**Funziona su Mac o Linux?** Oggi Windows 10/11 e Raspberry Pi OS. Il motore è Node/Electron: altri sistemi non sono supportati ufficialmente.

Altre risposte: **[docs/FAQ.md](docs/FAQ.md)**

---

## Stato del progetto

- **Versione**: 1.9.27 Beta (30 novembre 2026).
- **Aggiornamenti**: automatici e firmati (Hugging Face → sito → download server).
- **Bug e proposte**: apri una [issue](https://github.com/matteomastropasqua001-ui/tunti-docs/issues) con la versione e cosa è successo. I log sono in `%APPDATA%\Tunti\logs` (mascherano da soli le chiavi).

---

<p align="center">
  <b>VOLTALUNA</b> · Sviluppato a Barcellona · <a href="https://tunti.freedev.app">tunti.freedev.app</a><br>
  <sub>Questo repository contiene solo documentazione, immagini e link: nessun codice del progetto, nessun installer.</sub>
</p>
