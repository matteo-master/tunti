# Installare Tunti su Windows

**Requisiti**

| Voce | Minimo | Consigliato |
|---|---|---|
| Sistema | Windows 10 a 64 bit | Windows 11 a 64 bit |
| Memoria | 8 GB | 16 GB |
| Disco | 2,5 GB liberi | 5 GB (i modelli locali sono opzionali) |
| Rete | serve per le AI online | — |
| Scheda video | qualunque | una GPU aiuta i modelli locali |

---

## 1. Scarica

- Dal sito: <https://tunti.freedev.app> → **Download**
- Oppure direttamente: [`Tunti-Setup-1.9.28.exe`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Setup-1.9.28.exe) (1,69 GB)

Controlla l'impronta (facoltativo ma consigliato):

```powershell
Get-FileHash .\Tunti-Setup-1.9.28.exe -Algorithm SHA256
# 7D4DEBD939DD493BFD98BB56A82867BEEAA8C1AAFD2DD4A1B3797190872B73C5
```

## 2. Installa

1. Doppio clic sull'installer.
2. Windows mostra **SmartScreen** ("Windows ha protetto il PC"): Tunti non ha un certificato di firma a pagamento, quindi è normale. Clicca **Ulteriori informazioni → Esegui comunque**.
3. L'installazione è silenziosa e veloce (~1 minuto). Tunti va in `%LOCALAPPDATA%\Programs\Tunti` (non serve essere amministratore).
4. Alla fine si apre da solo. Se non lo fa, cerca **Tunti** nel menu Start.

> L'installazione non cancella le chat: i dati stanno in `%APPDATA%\Tunti` e restano tra una versione e l'altra.

## 3. Licenza

Al primo avvio Tunti chiede la licenza:

- **Prova**: 7 giorni, una per PC, senza carta. Premi *Prova gratis*.
- **Codice**: incolla il codice che hai ricevuto.
- **Account**: accedi con email o Google e Tunti prende da solo la licenza del tuo piano.

Senza licenza l'app non parte: è una scelta contro le copie pirata.

## 4. Primi cinque minuti

1. **Nome e lingua**: in *Impostazioni → Generale* scegli la lingua e come vuoi essere chiamato.
2. **Microfono e casse** (facoltativo): servono per la dettatura e la modalità Live.
3. **Prova un ordine**: *«apri il Blocco note e scrivi la lista della spesa»*, oppure *«cercami 10 palestre a Barcellona con il sito vecchio»*.
4. **Controllo del computer** è **spento** di default. Per far cliccare davvero Tunti attivalo in *Impostazioni → Controllo del computer*: chiede il permesso per ogni chat e `Ctrl+Alt+Esc` (o il mouse nell'angolo in alto a sinistra) lo ferma subito.

## Aggiornamenti

Tunti si aggiorna **da solo**: controlla la versione firmata su Hugging Face, ti chiede se installarla, la scarica, verifica sha512 e firma, e si riapre. Non devi fare niente.

Per controllare a mano: *Impostazioni → Aggiornamenti*.

## Disinstallazione

*Impostazioni di Windows → App → Tunti → Disinstalla.* I dati restano in `%APPDATA%\Tunti`: cancellali solo se vuoi ripartire da zero (copia prima la cartella `chats`).

---

## Problemi comuni

| Sintomo | Cosa fare |
|---|---|
| SmartScreen blocca l'installer | *Ulteriori informazioni → Esegui comunque* (manca il certificato di firma). |
| «Tunti ha bisogno di una licenza» | Attiva la prova gratis o incolla il codice; se hai un account, accedi dal sito. |
| Le risposte sono lente | Le AI gratuite hanno code e pause (Pollinations ~30 s). Tunti passa da solo al servizio successivo. |
| Un turno sembra bloccato | Premi **Stop**: dalla 1.9.19 si ferma subito. Se non basta, riavvia Tunti: la cronologia resta. |
| Il controllo del computer non clicca | Controlla l'interruttore in Impostazioni e di aver dato il permesso alla chat. |
| Disco pieno / installazione fallita | Servono ~2,5 GB liberi: l'installer include un motore offline da 1,1 GB. |
| Servono i log per una segnalazione | `%APPDATA%\Tunti\logs\tunti-AAAA-MM-GG.log` (le chiavi sono mascherate). |

---

Torna al **[README](../../README.it.md)** · Altre guide in **[docs/it](.)**
