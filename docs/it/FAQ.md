# Domande frequenti

## Generali

**Tunti è gratis?**
Tunti ha una **prova di 7 giorni**; poi serve un piano (Base o Pro) o un codice. Le **AI dentro** sono gratuite: Tunti non ti fa pagare nessun servizio AI e non chiede chiavi.

**Serve una chiave API?**
No. Tunti funziona con servizi gratuiti **senza chiave**. Se vuoi, puoi collegare le tue (Gemini, Groq, OpenRouter…) da **+ → Connettori**: sono un extra, non una necessità.

**Che lingue parla?**
Risponde in italiano, spagnolo e inglese, e segue la lingua in cui scrivi. L'interfaccia è IT/ES/EN.

**Su quali sistemi funziona?**
La versione ufficiale è quella per Windows 10/11 a 64 bit. Mac, Linux, Raspberry Pi, Android e iPhone sono in Beta. Cosa funziona su ogni dispositivo è scritto su [tunti.eu/installa](https://tunti.eu/installa).

**I miei dati dove finiscono?**
Chat, memoria e impostazioni sono salvate sul tuo PC in `%APPDATA%\Tunti`. Per rispondere, le AI online ricevono i tuoi messaggi e quello che serve al lavoro: file, foto, parti della chat e della memoria, e schermate quando Tunti guarda lo schermo. Quelle gratuite possono usarli per migliorare i loro modelli: non condividere dati personali o riservati. Queste richieste non passano da un nostro server; il nostro server aiuta solo a scegliere quale AI usare e non riceve mai quello che scrivi ([privacy](https://tunti.eu/privacy.html)).

**Tunti può cancellare i miei file?**
Cambia i file solo quando glielo chiedi e tiene una **copia di sicurezza** giornaliera prima di modificare. Il controllo del computer (clic, tasti) è **spento** di default, richiede permesso per ogni chat e ha il freno `Ctrl+Alt+Esc`.

## Installazione

**SmartScreen blocca l'installer.**
Normale: Tunti non ha un certificato di firma a pagamento. *Ulteriori informazioni → Esegui comunque*.

**L'installazione si blocca o non parte.**
Servono circa 8 GB liberi (l'installer include un motore offline da 1,1 GB). Chiudi i programmi pesanti e riprova.

**Posso farlo girare da una chiavetta USB?**
Sì: c'è la versione demo portatile per la chiavetta TUNTI.

**Come disinstallo?**
*Impostazioni di Windows → App → Tunti → Disinstalla.* I dati restano in `%APPDATA%\Tunti`.

## Uso quotidiano

**Tunti sembra bloccato.**
Premi **Stop**: dalla versione 1.9.19 il turno si ferma subito. Se non basta, riavvia Tunti — la cronologia resta.

**Le risposte sono lente.**
Le AI gratuite hanno code e pause (Pollinations circa una risposta ogni 30 s). Tunti passa da solo al servizio successivo; se vuoi velocità, usa un modello locale.

**Tunti dice «no free AI is reachable».**
Sei offline, oppure tutti i servizi gratuiti sono momentaneamente occupati. Controlla la connessione: il motore di riserva incluso dovrebbe rispondere da solo.

**Come gli insegno qualcosa?**
Scrivi *«impara: …»* (lezioni), *«ricorda che …»* (fatti), oppure usa *Guarda con me* su un video: alla fine ti propone le lezioni da tenere.

**Posso fermarlo mentre lavora?**
Sì: **Stop** nella chat, oppure `Ctrl+Alt+Esc` se sta controllando il computer.

## Ufficio IA

**Quanto costa l'ufficio?**
Niente: usa solo AI gratuite e dati gratuiti (mappa, immagini).

**Perché i lavoratori restano fermi?**
L'ufficio lavora **per ordini**: dagli un ordine e vedrai gli agenti muoversi. Senza ordine, aspettano.

**Posso fermarli o mandarli in pausa?**
Sì: i bottoni **Pausa**, **Al lavoro** e **A casa** nella pagina 3D.

**Perché non pubblicano su Instagram?**
Se Instagram chiede la configurazione del dispositivo o il login, Tunti si ferma (non insiste). Sblocca quella schermata dal telefono e riprova.

## Modelli locali

**Devo scaricarli?**
No. Il motore di base è già nell'installer. Sui PC adatti (almeno 11 GB di RAM, processore abbastanza veloce, spazio sul disco interno) Tunti scarica da solo, in sottofondo, un modello più capace di 2,15 GB; non lo fa a batteria o su reti a consumo. Lo metti in pausa, lo annulli o lo togli in Impostazioni › Modelli locali. Gli altri modelli sono facoltativi.

**E se non voglio mandare niente alle AI online?**
Accendi **Solo su questo PC** in Impostazioni › Modelli locali: rispondono solo i modelli del tuo PC, e ricerca web, immagini, video ed e-mail online restano spenti. Account, licenza e aggiornamenti continuano a usare la rete, e così i programmi che apri tu. Le risposte sono meno precise di quelle online.

**Quanta RAM serve?**
Da ~4 GB (solo testo) a ~6,5 GB (Q4 + projector). Con poca RAM usa IQ3 + projector Q8 oppure gemma3:4b.

**Posso cancellarli?**
Sì, **Remove** in Impostazioni → Local models.

## Problemi e segnalazioni

Apri una [issue](https://github.com/matteo-master/tunti/issues) indicando:

- versione di Tunti (*Impostazioni → Aggiornamenti*)
- sistema operativo
- cosa hai chiesto e cosa è successo
- se puoi, le ultime righe di `%APPDATA%\Tunti\logs` (le chiavi sono già mascherate)

---

Torna al **[README](../../README.it.md)** · Altre guide in **[docs/it](.)**
