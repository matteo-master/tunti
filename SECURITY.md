# Security

Grazie per aiutarci a tenere Tunti sicuro.

## Come segnalare una vulnerabilità

**Non aprire una issue pubblica** per un problema di sicurezza.

You can write in **English, Italian or Spanish**.

Write through the website <https://tunti.freedev.app> (private channel) including:

- cosa hai trovato e come si riproduce;
- versione di Tunti e sistema;
- se possibile, i passi minimi.

Risponderemo il prima possibile e, se vuoi, ti citeremo nei ringraziamenti.

## Come è fatto Tunti, in breve

- Le licenze sono **codici firmati** (Ed25519): la verifica è offline, con la chiave pubblica dentro l'app.
- Gli **aggiornamenti sono firmati** e verificati (sha512 + firma) prima dell'installazione.
- L'app impacchettata ha **Electron fuses**: niente debugger, niente codice fuori dal pacchetto.
- Le **chiavi API** dell'utente stanno sul suo PC, cifrate; nei log sono mascherate.
- Il server web del telefono (porta 20300) **non va mai esposto su internet**.
- I dati (chat, memoria) restano sul PC dell'utente.

## Cosa NON è una vulnerabilità

- SmartScreen che avvisa: l'app non ha un certificato di firma a pagamento.
- Il controllo del computer che clicca: è una funzione, spenta di default, con permesso per chat e freno `Ctrl+Alt+Esc`.
- Servizi AI gratuiti che rispondono lenti o si fermano: è il loro comportamento, non un bug di Tunti.

Grazie.
