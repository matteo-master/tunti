# Tunti per iPhone

Un'app che tiene dentro il vero motore di Tunti: funziona da sola, senza un altro computer acceso. Apple non permette a nessuna app di toccare le altre app, quindi qui Tunti apre app, prepara messaggi e chiamate e avvia i Comandi rapidi, ma non tocca lo schermo al posto tuo.

`strumenti/prepara.sh <indirizzo del pacchetto Universal> <sha256>`, poi `xcodegen` e Xcode. Il lavoro `iphone` di GitHub Actions compila, prova l'app in un iPhone virtuale e lascia `Tunti.ipa` senza firma: la firma la mette l'Apple ID di chi la installa.
