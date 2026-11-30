# Modelli locali (opzionali)

Tunti **non ha bisogno** di modelli locali: funziona con le AI gratuite online e, senza internet, con il motore di riserva incluso nell'installer.

Se vuoi un cervello che gira **sul tuo PC**, in **Impostazioni → Local models** trovi un bottone per ogni modello. Scarichi solo quello che vuoi, lo rimuovi con un clic e l'installer resta leggero (1,69 GB).

---

## Cosa puoi scaricare

| Modello | Peso | A cosa serve | Note |
|---|---|---|---|
| **Nemotron 3.5 Bolt E4B · Q4_K_XL** | 4,7 GB | scrivere e ragionare in locale | 8B parametri (4B attivi), 64K di contesto, multilingua |
| **Nemotron 3.5 Bolt E4B · Q4_K_M NVIDIA** | 5,8 GB | uguale, quantizzazione ufficiale NVIDIA |  |
| **Nemotron 3.5 Bolt E4B · IQ3_XXS** | 3,4 GB | la variante per PC con poca RAM | quella che entra insieme al projector su 16 GB |
| **Projector immagini** (mmproj) | 0,5 GB | fa **vedere le foto** a Bolt | versione Q8, la più leggera |
| **gemma3:4b** (Ollama) | 3,4 GB | visione locale alternativa | più leggera e più veloce, si scarica da Ollama |

Tutti i modelli di Bolt sono a licenza aperta (openmdw-1.1): uso personale e commerciale permesso.

## Requisiti di RAM (importante)

Un modello locale viene caricato **interamente in memoria**. Indicativamente:

| Cosa usi | RAM libera necessaria |
|---|---|
| Solo testo, Bolt IQ3 | ~4 GB |
| Bolt IQ3 + projector (visione) | ~5 GB |
| Bolt Q4 + projector | ~6,5 GB |
| gemma3:4b (visione) | ~4 GB |

Se la RAM non basta Tunti **te lo dice** con un messaggio chiaro (*«RAM libera insufficiente: servono circa X GB…»*) e, se c'è, passa da solo a un modello più leggero. Non resta mai appeso.

> Consiglio: chiudi qualche scheda del browser prima di usare la visione locale. Su un PC da 16 GB con il browser aperto, la combinazione che funziona è **IQ3 + projector Q8**.

## Come si scarica

1. **Impostazioni → Local models**
2. Premi **Download** sulla riga che ti interessa: vedi l'avanzamento.
3. Per liberare spazio: **Remove**.

Da chat puoi anche dire: *«scarica Nemotron Bolt»*, *«che modello locale hai?»*, *«libera lo spazio»*.

## Come si usa

- **Visione**: allega una foto in chat (o chiedi *«guarda questo screenshot»*). Tunti usa prima le AI online che vedono; se non ci sono, usa il modello locale.
- **Testo**: se le AI online non rispondono, Tunti prova i motori locali disponibili, dal più leggero al più capiente.

I file stanno in `%LOCALAPPDATA%\Tunti\models`. Puoi aprirla dal bottone **Open folder**.

## Domande frequenti

**Devo scaricarli?** No. Sono per chi vuole privacy totale o lavorare offline.

**Perché Bolt a volte non risponde?** Il modello è nuovo: su CPU è lento (10–40 secondi per una risposta breve) e il projector richiede parecchia RAM. Se qualcosa non regge, Tunti passa a gemma3:4b e lo scrive nel log.

**Posso cancellare tutto?** Sì: **Remove** su ogni riga. Non resta niente nel sistema.

---

Torna al **[README](../../README.it.md)** · Altre guide in **[docs/it](.)**
