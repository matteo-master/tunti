# Tunti en el teléfono y el teléfono controlado por Tunti

Hay **dos cosas distintas** con el teléfono:

1. **La app de Tunti en el teléfono** (PWA): un chat que usa el Tunti que corre en el PC o en el Brain.
2. **El teléfono controlado por Tunti** (Android/iPhone conectados al Brain): Tunti lee la pantalla y toca por ti.

---

## 1. La app de Tunti en el teléfono (PWA)

Tunti tiene un servidor web integrado (puerto **20300**, apagado por defecto). Actívalo en *Ajustes → Servidor del teléfono*: aparecen un **código QR** y un código de acceso.

1. Activa el servidor en el PC (o pídeselo al Brain).
2. Escanea el QR con el teléfono.
3. Introduce el código de acceso.
4. *Añadir a la pantalla de inicio*: se comporta como una app real.

Puedes **chatear** con Tunti, enviarle **fotos y archivos**, **dictar** y usar el **modo Live** (hablarle por voz).

> **Seguridad**: el servidor escucha solo en tu red local. Nunca lo expongas a internet.

## 2. El teléfono controlado (a través del Brain)

Conecta el teléfono al **Tunti Brain** por USB (Android: *Opciones de desarrollador → Depuración USB*, luego acepta el permiso en el teléfono. iPhone: el puente `mobilerun` en la Pi).

Luego pide, por ejemplo:

- *«mira la pantalla del teléfono»* → Tunti lee lo que hay (textos, botones, app delante)
- *«abre Instagram y publica la foto de la carpeta de trabajo»*
- *«responde a Marco en WhatsApp»*
- *«busca un bar en Maps y llámalo»*

### Cómo trabaja (y sus límites)

- **Mira primero, actúa después**: cada paso es *mira → acción → comprueba qué pasó*.
- **Toca por texto**: busca el botón por su etiqueta, no por coordenadas fijas.
- **No envía mensajes por su cuenta**: solo lo que le pides.
- **Sin spam**: nada de follows ni likes a cuentas que no hayas nombrado; topes diarios (3 posts, 20 follows, 15 likes, 10 DM).
- **Si algo falla lo dice**, en vez de insistir en la pantalla.

### Instagram: qué hace falta

- La cuenta debe estar **ya configurada** en el teléfono (acceso hecho a mano, pantallas de inicio completadas).
- Si Instagram muestra *«Configurar en un dispositivo nuevo»* o pide la ubicación, Tunti se para y te avisa: **desbloquea esa pantalla desde el teléfono** y reintenta.

## 3. La oficina AI y el teléfono

En la **oficina AI**, **Alba** (social media) puede usar el teléfono: preparas los contenidos en la oficina y ella los publica, respetando los topes. Ver [GUIDE-AI-OFFICE.md](GUIDE-AI-OFFICE.md).

---

Vuelve al **[README](../../README.es.md)** · Más guías en **[docs/es](.)**
