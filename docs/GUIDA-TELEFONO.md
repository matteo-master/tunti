# Tunti sul telefono e il telefono comandato da Tunti

Ci sono **due cose diverse** che riguardano il telefono:

1. **L'app di Tunti sul telefono** (PWA): una chat che usa il Tunti del PC o del Brain dal tuo telefono.
2. **Il telefono comandato da Tunti** (Android/iPhone collegati via USB al Brain): Tunti guarda lo schermo e tocca al posto tuo.

---

## 1. L'app di Tunti sul telefono (PWA)

Tunti ha un server web integrato (porta **20300**, spento di default).
Si attiva in *Impostazioni → Server del telefono*: compare un **QR code** e un codice di accesso.

1. Attiva il server sul PC (o chiedi al Brain).
2. Inquadra il QR con il telefono.
3. Inserisci il codice di accesso.
4. *Aggiungi alla schermata Home*: diventa un'app vera.

Cosa puoi fare: **chattare** con Tunti, mandargli **foto e file**, **dettare**, usare la **modalità Live** (parlare a voce).

> **Sicurezza**: il server ascolta solo sulla tua rete locale. Non esporlo mai su internet.

## 2. Il telefono comandato (via Brain)

Collega il telefono via **USB al Tunti Brain** (Android: *Opzioni sviluppatore → Debug USB*, e accetta il permesso sul telefono. iPhone: ponte `mobilerun` sul Pi).

Poi chiedi, per esempio:

- *«guarda lo schermo del telefono»* → Tunti legge cosa c'è (testi, pulsanti, app davanti)
- *«apri Instagram e pubblica la foto della cartella lavori»*
- *«rispondi a Marco su WhatsApp»*
- *«cerca un bar su Maps e chiamalo»*

### Come lavora (e i suoi limiti)

- **Guarda prima, agisce dopo**: ogni passo è *look → azione → guarda cosa è successo*.
- **Tocca per testo**: cerca il bottone con l'etichetta esatta, non a coordinate fisse.
- **Non manda messaggi da solo**: solo quello che gli chiedi.
- **Non fa spam**: niente follow o like ad account che non hai nominato; tetti giornalieri (3 post, 20 follow, 15 like, 10 DM).
- **Se qualcosa non riesce lo dice**, invece di insistere a caso.

### Instagram: cosa serve

- L'account deve essere **già configurato** sul telefono (accesso fatto a mano, schermate di setup completate).
- Se Instagram mostra *«Configurar en un dispositivo nuevo»* o chiede la posizione, Tunti si ferma e te lo scrive: **sblocca quella schermata dal telefono** e riprova.

## 3. L'ufficio IA e il telefono

Nell'**ufficio IA**, **Alba** (social media) può usare il telefono: prepari i contenuti nell'ufficio e lei li pubblica, rispettando i tetti. Vedi [GUIDA-UFFICIO-IA.md](GUIDA-UFFICIO-IA.md).

---

Torna al **[README](../README.md)** · Altre guide in **[docs/](.)**
