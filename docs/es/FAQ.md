# Preguntas frecuentes

## Generales

**¿Tunti es gratis?**
Tunti tiene una **prueba de 7 días**; después hace falta un plan (Base o Pro) o un código. Las **AI de dentro** son gratuitas: Tunti no te cobra ningún servicio AI y no pide claves.

**¿Hace falta una clave API?**
No. Tunti funciona con servicios gratuitos **sin clave**. Si quieres, puedes conectar las tuyas (Gemini, Groq, OpenRouter…) desde **+ → Conectores**: son un extra, no una necesidad.

**¿Qué idiomas habla?**
Responde en español, inglés e italiano, y sigue el idioma en el que escribes. La interfaz es ES/EN/IT.

**¿En qué sistemas funciona?**
La versión oficial es la de Windows 10/11 de 64 bits. Mac, Linux, Raspberry Pi, Android y iPhone están en Beta. Lo que funciona en cada dispositivo está en [tunti.eu/installa](https://tunti.eu/installa).

**¿Adónde van mis datos?**
Los chats, la memoria y los ajustes se guardan en tu PC en `%APPDATA%\Tunti`. Para responder, las IA en línea reciben tus mensajes y lo que haga falta para el trabajo: archivos, fotos, partes del chat y de la memoria, y capturas cuando Tunti mira la pantalla. Las gratuitas pueden usarlos para mejorar sus modelos: no compartas datos personales o confidenciales. Estas peticiones no pasan por un servidor nuestro; nuestro servidor solo ayuda a elegir qué IA usar y nunca recibe lo que escribes ([privacidad](https://tunti.eu/privacy.html)).

**¿Tunti puede borrar mis archivos?**
Cambia archivos solo cuando se lo pides y guarda una **copia de seguridad** diaria antes de modificar. El control del ordenador (clics, teclas) está **apagado** por defecto, pide permiso por chat y tiene el freno `Ctrl+Alt+Esc`.

## Instalación

**SmartScreen bloquea el instalador.**
Normal: Tunti no tiene certificado de firma de pago. *Más información → Ejecutar de todas formas*.

**La instalación se bloquea o no arranca.**
Hacen falta unos 8 GB libres (el instalador incluye un motor offline de 1,1 GB). Cierra programas pesados y reintenta.

**¿Puedo ejecutarlo desde un pendrive?**
Sí: existe la versión demo portátil para el pendrive TUNTI.

**¿Cómo desinstalo?**
*Ajustes de Windows → Aplicaciones → Tunti → Desinstalar.* Los datos quedan en `%APPDATA%\Tunti`.

## Uso diario

**Tunti parece bloqueado.**
Pulsa **Stop**: desde la versión 1.9.19 el turno se detiene al instante. Si no basta, reinicia Tunti — el historial se conserva.

**Las respuestas son lentas.**
Las AI gratuitas tienen colas y pausas (Pollinations, más o menos una respuesta cada 30 s). Tunti pasa solo al servicio siguiente; si quieres velocidad, usa un modelo local.

**Tunti dice «no free AI is reachable».**
Estás sin conexión, o todos los servicios gratuitos están ocupados un momento. Comprueba la conexión: el motor de reserva incluido debería responder solo.

**¿Cómo le enseño algo?**
Escribe *«aprende: …»* (lecciones), *«recuerda que …»* (hechos), o usa *Mira conmigo* en un vídeo: al final te propone las lecciones que quiere guardar.

**¿Puedo pararlo mientras trabaja?**
Sí: **Stop** en el chat, o `Ctrl+Alt+Esc` si está controlando el ordenador.

## Oficina AI

**¿Cuánto cuesta la oficina?**
Nada: usa solo AI gratuitas y datos gratuitos (mapa, imágenes).

**¿Por qué los trabajadores están parados?**
La oficina trabaja **por órdenes**: dale una y verás a los agentes moverse. Sin orden, esperan.

**¿Puedo pararlos o mandarlos a descansar?**
Sí: los botones **Pausa**, **Al trabajo** y **A casa** en la página 3D.

**¿Por qué no publican en Instagram?**
Si Instagram pide la configuración del dispositivo o el login, Tunti se para (no insiste). Desbloquea esa pantalla desde el teléfono y reintenta.

## Modelos locales

**¿Tengo que descargarlos?**
No. El motor básico ya viene en el instalador. En los PC adecuados (al menos 11 GB de RAM, un procesador bastante rápido, espacio en el disco interno) Tunti descarga solo, en segundo plano, un modelo más capaz de 2,15 GB; no lo hace con batería ni en redes de uso medido. Lo pausas, lo cancelas o lo quitas en Ajustes › Modelos locales. Los demás modelos son opcionales.

**¿Y si no quiero enviar nada a las IA en línea?**
Activa **Solo en este PC** en Ajustes › Modelos locales: solo responden los modelos de tu PC, y la búsqueda web, las imágenes, los vídeos y el correo en línea quedan apagados. La cuenta, la licencia y las actualizaciones siguen usando la red, igual que los programas que abras tú. Las respuestas son menos precisas que las de las IA en línea.

**¿Cuánta RAM necesito?**
Desde ~4 GB (solo texto) hasta ~6,5 GB (Q4 + proyector). Con poca RAM usa IQ3 + proyector Q8 o gemma3:4b.

**¿Puedo borrarlos?**
Sí, **Remove** en Ajustes → Modelos locales.

## Problemas e informes

Abre una [issue](https://github.com/matteo-master/tunti/issues) indicando:

- versión de Tunti (*Ajustes → Actualizaciones*)
- sistema operativo
- qué pediste y qué pasó
- si puedes, las últimas líneas de `%APPDATA%\Tunti\logs` (las claves ya están ocultas)

---

Vuelve al **[README](../../README.es.md)** · Más guías en **[docs/es](.)**
