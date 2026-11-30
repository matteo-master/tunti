# Tunti sul telefono e il telefono comandato da Tunti

Ci sono **due cose diverse** che riguardano il telefono:

1. **L'app di Tunti sul telefono** (PWA): una chat che usa il Tunti in esecuzione sul PC o sul Brain.
2. **Il telefono comandato da Tunti** (Android/iPhone collegati al Brain): Tunti legge lo schermo e tocca al posto tuo.

---

## 1. L'app di Tunti sul telefono (PWA)

Tunti ha un server web integrato (porta **20300**, spento di default). Attivalo in *Impostazioni → Server del telefono*: compaiono un **QR code** e un codice di accesso.

1. Attiva il server sul PC (o chiedilo al Brain).
2. Inquadra il QR con il telefono.
3. Inserisci il codice di accesso.
4. *Aggiungi alla schermata Home*: diventa un'app vera.

Puoi **chattare** con Tunti, mandare **foto e file**, **dettare** e usare la **modalità Live** (parlargli a voce).

> **Sicurezza**: il server ascolta solo sulla tua rete locale. Non esporlo mai su internet.

## 2. Il telefono comandato (tramite il Brain)

Collega il telefono al **Tunti Brain** via USB (Android: *Opzioni sviluppatore → Debug USB*, poi accetta il permesso sul telefono. iPhone: il ponte `mobilerun` sul Pi).

Poi chiedi, per esempio:

- *«guarda lo schermo del telefono»* → Tunti legge cosa c'è (testi, pulsanti, app davanti)
- *«apri Instagram e pubblica la foto della cartella lavori»*
- *«rispondi a Marco su WhatsApp»*
- *«cerca un bar su Maps e chiamalo»*

### Come lavora (e i suoi limiti)

- **Guarda prima, agisce dopo**: ogni passo è *guarda → azione → controlla cosa è successo*.
- **Tocca per testo**: cerca il pulsante con l'etichetta, non coordinate fisse.
- **Non manda messaggi da solo**: solo quello che gli chiedi.
- **Niente spam**: niente follow o like ad account che non hai nominato; tetti giornalieri (3 post, 20 follow, 15 like, 10 DM).
- **Se qualcosa non riesce lo dice**, invece di insistere sulla schermata.

### Instagram: cosa serve

- L'account deve essere **già configurato** sul telefono (accesso fatto a mano, schermate di avvio completate).
- Se Instagram mostra *«Configurar en un dispositivo nuevo»* o chiede la posizione, Tunti si ferma e te lo dice: **sblocca quella schermata dal telefono** e riprova.

## 3. L'ufficio IA e il telefono

Nell'**ufficio IA**, **Alba** (social media) può usare il telefono: prepari i contenuti nell'ufficio e lei li pubblica, rispettando i tetti. Vedi [GUIDE-AI-OFFICE.md](GUIDE-AI-OFFICE.md).

---

Torna al **[README](../../README.it.md)** · Altre guide in **[docs/it](.)**
