# Installare Tunti su Windows

**Requisiti**

| Voce | Minimo | Consigliato |
|---|---|---|
| Sistema | Windows 10 a 64 bit | Windows 11 a 64 bit |
| Memoria | 8 GB | 16 GB |
| Disco | 2,5 GB liberi | 5 GB (i modelli locali sono opzionali) |
| Rete | necessaria per le AI online | — |
| Scheda video | qualunque | una GPU aiuta i modelli locali |

---

## 1. Scarica

- Dal sito: <https://tunti.freedev.app> → **Scarica**
- Oppure direttamente: [`Tunti-Setup-1.9.27.exe`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Setup-1.9.27.exe) (1,69 GB)

Controlla l'impronta (facoltativo ma consigliato):

```powershell
Get-FileHash .\Tunti-Setup-1.9.27.exe -Algorithm SHA256
# DDB54423EC309246492D9F64CC1621960CB9EB67F0416B2445A37A5FD1576805
```

## 2. Installa

1. Doppio clic sull'installer.
2. Windows mostrerà **SmartScreen** («Windows ha protetto il PC»): Tunti non ha un certificato di firma a pagamento, quindi è normale. Clicca **Ulteriori informazioni → Esegui comunque**.
3. L'installazione è silenziosa e rapida (~1 minuto). Tunti si installa in `%LOCALAPPDATA%\Programs\Tunti` (non serve essere amministratore).
4. Alla fine si apre da solo. Se non lo fa, cerca **Tunti** nel menu Start.

> L'installazione **non** cancella le tue chat: i dati vivono in `%APPDATA%\Tunti` e restano tra una versione e l'altra.

## 3. Licenza

Al primo avvio Tunti chiede la licenza:

- **Prova**: 7 giorni, una per PC, senza carta. Premi *Prova gratis*.
- **Codice**: se hai un codice (dal sito o da un amico), incollalo.
- **Account**: accedi con e-mail o Google: Tunti prende da solo il codice del tuo piano.

Senza licenza l'app non parte: è una scelta del progetto, per evitare copie pirata.

## 4. Primo giro (5 minuti)

1. **Nome e lingua**: in *Impostazioni → Generale* scegli la lingua (IT/ES/EN) e come vuoi essere chiamato.
2. **Microfono e casse** (facoltativo): servono per la dettatura e per la modalità Live.
3. **Prova un ordine**: *«apri il Blocco note e scrivi la lista della spesa»*, oppure *«cercami 10 palestre a Barcellona con il sito vecchio»*.
4. **Controllo del computer**: è **spento** di default. Se vuoi che Tunti clicchi davvero, attivalo in *Impostazioni → Controllo del computer*: per ogni chat chiederà il permesso, e il freno `Ctrl+Alt+Esc` (o il mouse nell'angolo in alto a sinistra) ferma tutto.

## Aggiornamenti

Tunti si aggiorna **da solo**: controlla la versione firmata su Hugging Face, ti chiede se installarla, la scarica, verifica sha512 e firma, e si riapre. Non devi fare niente.

Per controllare a mano: *Impostazioni → Aggiornamenti*.

## Disinstallazione

*Impostazioni di Windows → App → Tunti → Disinstalla.* I tuoi dati restano in `%APPDATA%\Tunti`: cancellali a mano solo se vuoi ripartire da zero (copia prima la cartella `chats`).

---

## Problemi comuni

| Sintomo | Cosa fare |
|---|---|
| SmartScreen blocca l'installer | *Ulteriori informazioni → Esegui comunque* (l'app non ha certificato di firma). |
| «Tunti ha bisogno di una licenza» | Attiva la prova gratis o incolla il codice; se hai un account, accedi dal sito. |
| Le risposte sono lente | Le AI gratuite hanno code e pause (Pollinations ~30 s). Tunti passa da solo al servizio successivo. |
| Un turno sembra bloccato | Premi **Stop**: dalla 1.9.19 si ferma subito. Se non basta, chiudi e riapri Tunti (il lavoro riprende dalla cronologia). |
| Il controllo del computer non clicca | Controlla di aver attivato l'interruttore in Impostazioni e di aver dato il permesso alla chat. |
| Il PC è pieno / l'installazione fallisce | Serve ~2,5 GB liberi: l'installer contiene un motore offline da 1,1 GB. |
| Vuoi i log per una segnalazione | `%APPDATA%\Tunti\logs\tunti-AAAA-MM-GG.log` (le chiavi sono mascherate). |

---

Torna al **[README](../README.md)** · Altre guide in **[docs/](.)**
