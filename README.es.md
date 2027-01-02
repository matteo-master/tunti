# Tunti

<p align="center">
  <a href="README.md"><img alt="English" src="https://img.shields.io/badge/EN-English-5eead4?style=flat-square&labelColor=0d1226"></a>
  <a href="README.it.md"><img alt="Italiano" src="https://img.shields.io/badge/IT-Italiano-82f53b?style=flat-square&labelColor=0d1226"></a>
  <a href="README.es.md"><img alt="Español" src="https://img.shields.io/badge/ES-Espa%C3%B1ol-fb7185?style=flat-square&labelColor=0d1226"></a>
</p>

<p align="center">
  <img src="assets/banner.svg" alt="Tunti — el asistente AI que trabaja en tu PC" width="100%">
</p>

<p align="center">
  <b>El asistente AI para ordenador, Raspberry Pi y teléfono que no solo responde: lo hace por ti.</b><br>
  Solo AI gratuitas, sin claves API · desarrollado en Barcelona · VOLTALUNA
</p>

<p align="center">
  <a href="https://tunti.eu"><img alt="Web" src="https://img.shields.io/badge/web-tunti.eu-82f53b?style=for-the-badge&labelColor=0d1226"></a>
  <a href="https://tunti.eu/installa"><img alt="Descarga" src="https://img.shields.io/badge/descarga-tunti.eu%2Finstalla-5eead4?style=for-the-badge&labelColor=0d1226"></a>
  <img alt="Plataformas" src="https://img.shields.io/badge/Windows%20%C2%B7%20Mac%20%C2%B7%20Linux%20%C2%B7%20Raspberry%20Pi%20%C2%B7%20Android%20%C2%B7%20iPhone-fb7185?style=for-the-badge&labelColor=0d1226">
</p>

---

## Qué es Tunti

**Tunti** es un agente AI para el ordenador: un chat que, cuando le pides algo, **actúa de verdad**. Abre programas, usa el ratón y el teclado (con tu permiso), lee y edita archivos, busca en la web, escribe código, webs y juegos, crea imágenes, vídeos y modelos 3D, trabaja en Unreal Engine y controla el PC y el teléfono.

El mismo motor corre en tres sitios:

| Dónde | Qué es |
|---|---|
| **Tunti para PC** | App para Windows 10/11 (Mac y Linux en Beta): el agente completo, con la **oficina AI en 3D**. |
| **Tunti Brain** | El Tunti siempre encendido de casa, en Raspberry Pi 5: lo llamas por su nombre, responde con voz, ve con la cámara, controla los teléfonos. |
| **Tunti Face** | Una pequeña pantalla táctil (ESP32) de escritorio que habla con el PC y con el Brain. |

También hay **app para el teléfono** (una PWA servida por el PC o el Brain) y un **pendrive USB** para la demo y la instalación sin conexión.

> **Sin costes ocultos.** Tunti usa una cadena de AI **gratuitas y sin claves** (Kilo, MiniCPM, Pollinations…), con un motor local de reserva siempre incluido. Sin cuenta AI, sin tarjeta, sin créditos.

---

## Descarga

Todo empieza en una sola página, siempre actualizada: **[tunti.eu/installa](https://tunti.eu/installa)**. Allí están la última versión, el enlace para tu dispositivo y las huellas SHA-256 para comprobar.

| Dispositivo | Cómo se instala | Estado |
|---|---|---|
| **Windows 10/11** (64 bits) | descarga el instalador desde la [página](https://tunti.eu/installa) (unos 1,7 GB, motor offline incluido) | oficial |
| **Mac y Linux** | un solo comando en el terminal (abajo) | Beta |
| **Raspberry Pi 4 y 5** | el mismo comando: también puede instalar el **Tunti Brain** completo | Beta |
| **Android y iPhone** | sigue los pasos de la [página](https://tunti.eu/installa) | Beta |
| **Tunti Face** (ESP32) | sigue los pasos de la [página](https://tunti.eu/installa) | Beta |

En Mac, Linux y Raspberry Pi:

```bash
curl -fsSL https://tunti.eu/install | sh
```

El comando reconoce el dispositivo, descarga la versión adecuada y comprueba su huella antes de instalarla.

> En este repositorio **no hay instaladores**: solo documentación, imágenes y pruebas públicas de instalación.

---

## Instalación en tres pasos

1. **Descarga** Tunti para Windows desde [tunti.eu/installa](https://tunti.eu/installa) y ábrelo. Windows puede mostrar el aviso SmartScreen (la app no tiene certificado de firma de pago): primero comprueba que la huella SHA-256 sea igual a la escrita en la web, luego *Más información → Ejecutar de todas formas*. Para los demás dispositivos sigue la misma página.
2. **Instala** y abre Tunti. Al primer arranque pide la licencia: tienes **7 días de prueba** automáticos, o activas un código.
3. **Entra** con tu cuenta (email o Google) desde la web: Tunti obtiene sola la licencia de tu plan.

Guía completa, requisitos y problemas habituales: **[docs/es/INSTALL-WINDOWS.md](docs/es/INSTALL-WINDOWS.md)** · Para la Raspberry: **[docs/es/INSTALL-RASPBERRY.md](docs/es/INSTALL-RASPBERRY.md)**

---

## Cómo es

<p align="center">
  <img src="assets/ufficio-3d.png" alt="La oficina AI en 3D de Tunti" width="49%">
  <img src="assets/ufficio-pausa.png" alt="Los trabajadores en pausa: cigarro, merienda y consola" width="49%">
</p>
<p align="center">
  <sub><b>A la izquierda</b>: la oficina AI en 3D con los 16 agentes y la CEO Vera. <b>A la derecha</b>: la pausa — se sale del escritorio, se fuma, se merienda y se juega a la consola.</sub>
</p>

<p align="center">
  <sub><b>Ajustes → Modelos locales</b>: los modelos opcionales se descargan con un botón y se borran con un clic. El instalador sigue ligero.</sub>
</p>

---

## Qué sabe hacer

| Área | Ejemplos |
|---|---|
| **Ordenador** | abre programas, hace clic, escribe, rellena formularios, mira la pantalla (permiso por chat, freno `Ctrl+Alt+Esc`) |
| **Archivos y código** | lee y escribe archivos y proyectos enteros, webs, scripts; copia de seguridad antes de cada cambio |
| **Web** | busca, lee páginas, resume, encuentra empresas y contactos reales (OpenStreetMap) |
| **Contenido** | textos, captions, imágenes AI, vídeos cortos, modelos 3D, foto → 3D |
| **Unreal Engine** | crea proyectos, importa modelos, coloca objetos, laberintos de terror, empaqueta el juego |
| **Oficina AI en 3D** | una CEO AI (Vera) y 16 agentes en 4 departamentos que trabajan de verdad, con turnos y topes diarios |
| **Teléfono** | lee la pantalla, abre apps, toca, escribe, WhatsApp e Instagram (solo cuando se lo pides) |
| **Voz** | habla (Kokoro, offline), escucha (Whisper), modo Live, "Mira conmigo" |
| **Memoria** | recuerda los hechos que le cuentas, tus costumbres y las lecciones que le enseñas; historial infinito |
| **Casa** | Brain siempre encendido, Face en el escritorio, cámaras y sensores |

---

## La oficina AI en 3D

Dale una orden — *«oficina: encuentra 20 restaurantes en Gràcia sin web y prepara los mensajes»* — y la CEO AI la reparte entre los agentes adecuados. Trabajan en paralelo, cada uno escribe su trabajo, y al final tienes un **informe** con resultados reales.

- **Turnos**: *«trabajad 8 horas»* → rondas en segundo plano, una cada 30–180 minutos, el chat queda libre.
- **Topes diarios de verdad** para no bloquear las cuentas: **3 posts, 20 follows, 15 likes, 10 mensajes al día**, comprobados antes de cada acción.
- **Botones** en la página 3D: **Pausa** (los trabajadores dejan el escritorio), **Al trabajo**, **A casa** (fin de turno).

Guía: **[docs/es/GUIDE-AI-OFFICE.md](docs/es/GUIDE-AI-OFFICE.md)**

---

## Modelos locales (opcionales)

Tunti funciona **sin** descargar nada. Si quieres un cerebro propio, en **Ajustes → Modelos locales** tienes un botón por modelo:

| Modelo | Peso | Para qué |
|---|---|---|
| **Nemotron 3.5 Bolt E4B** (q4 / iq3) | 4,7 / 3,4 GB | modelo abierto de NVIDIA (8B totales, 4B activos, 64K de contexto) |
| **Proyector de imágenes** (Q8) | 0,5 GB | hace que Bolt **vea fotos**, offline |
| **gemma3:4b** (Ollama) | 3,4 GB | visión local alternativa, más ligera |

Todo se borra con un clic: el instalador sigue ligero. Requisitos de RAM: **[docs/es/LOCAL-MODELS.md](docs/es/LOCAL-MODELS.md)**

---

## Cuenta, licencia y precios

- **Prueba**: 7 días, una por PC, sin tarjeta.
- **Planes**: Base y Pro (más dispositivos), gestionados desde la web.
- **Licencia**: un código firmado (Ed25519). Sin licencia Tunti no arranca: es una decisión contra las copias pirata.
- Pagos: Gumroad (Paddle pendiente de aprobación).

Detalles: **[docs/es/ACCOUNT-AND-LICENCES.md](docs/es/ACCOUNT-AND-LICENCES.md)** · Contrato de uso: **[docs/LICENSE.md](docs/LICENSE.md)**

---

## Guías

| Guía | Contenido |
|---|---|
| [Instalación en Windows](docs/es/INSTALL-WINDOWS.md) | requisitos, SmartScreen, licencia, actualizaciones, desinstalación |
| [Instalación en la Raspberry](docs/es/INSTALL-RASPBERRY.md) | un solo comando, servicios, portal de configuración, Brain |
| [Oficina AI](docs/es/GUIDE-AI-OFFICE.md) | órdenes, turnos, topes, botones, informes |
| [Teléfono](docs/es/GUIDE-PHONE.md) | app web, QR, órdenes desde el teléfono, control del teléfono |
| [Brain y Face](docs/es/GUIDE-BRAIN-AND-FACE.md) | voz, cámara, pantalla ESP32, fuera de casa |
| [Modelos locales](docs/es/LOCAL-MODELS.md) | Bolt, proyector, gemma3, RAM, descargas |
| [FAQ](docs/es/FAQ.md) | preguntas frecuentes y problemas habituales |
| [Novedades](docs/es/CHANGELOG.md) | qué ha cambiado, versión por versión |

Las mismas guías están en **[inglés](docs/en/)** y en **[italiano](docs/it/)**.

---

## Preguntas frecuentes (breve)

**¿Hace falta una clave API?** No. Tunti funciona con servicios gratuitos sin clave. Si quieres puedes conectar las tuyas (Gemini, Groq…) desde **+ → Conectores**, pero no es necesario.

**¿Hace falta internet?** Para las AI online sí: son servicios gratuitos. Con los modelos locales descargados y el motor de reserva incluido, Tunti sigue funcionando también offline.

**¿Adónde van mis datos?** Los chats, la memoria y los ajustes se guardan en tu PC (`%APPDATA%\Tunti`). Para responder, las IA en línea reciben tus mensajes y lo que haga falta para el trabajo: archivos, fotos, partes del chat y de la memoria, y capturas cuando Tunti mira la pantalla. Las gratuitas pueden usarlos para mejorar sus modelos: no compartas datos personales o confidenciales. Estas peticiones no pasan por un servidor nuestro; nuestro servidor solo ayuda a elegir qué IA usar y nunca recibe lo que escribes ([privacidad](https://tunti.eu/privacy.html)).

**¿Puedo usarlo en varios PC?** El plan Base es 1 dispositivo, el Pro 3.

**¿Funciona en Mac o Linux?** Sí, en Beta, igual que en Raspberry Pi, Android y iPhone. La versión oficial es la de Windows 10/11. Lo que funciona en cada dispositivo está en [tunti.eu/installa](https://tunti.eu/installa).

Más respuestas: **[docs/es/FAQ.md](docs/es/FAQ.md)**

---

- **Código de la web**: las páginas de <https://tunti.eu> están en [matteo-master/tunti-site](https://github.com/matteo-master/tunti-site) y Hostinger las publica en cada push.

## Estado del proyecto

- **Versión**: oficial para Windows; los demás sistemas están en Beta. La última versión y las novedades están siempre en [tunti.eu/novita.html](https://tunti.eu/novita.html).
- **Actualizaciones**: automáticas y firmadas. La app de iPhone se actualiza instalando la versión nueva desde la web.
- **Bugs y propuestas**: abre una [issue](https://github.com/matteo-master/tunti/issues) con la versión y lo que ha pasado. Los logs están en `%APPDATA%\Tunti\logs` (las claves ya están ocultas).

---

<p align="center">
  <b>VOLTALUNA</b> · Desarrollado en Barcelona · <a href="https://tunti.eu">tunti.eu</a><br>
  <sub>Este repositorio contiene solo documentación, imágenes y enlaces: ningún código del proyecto, ningún instalador.</sub>
</p>
