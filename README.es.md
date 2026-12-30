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
  <b>El asistente AI para Windows y Raspberry Pi que no solo responde: lo hace por ti.</b><br>
  Solo AI gratuitas, sin claves API · desarrollado en Barcelona · VOLTALUNA
</p>

<p align="center">
  <a href="https://tunti.eu"><img alt="Web" src="https://img.shields.io/badge/web-tunti.eu-82f53b?style=for-the-badge&labelColor=0d1226"></a>
  <a href="https://huggingface.co/datasets/masterbudz01/tunti"><img alt="Descarga" src="https://img.shields.io/badge/descarga-Hugging%20Face-5eead4?style=for-the-badge&labelColor=0d1226"></a>
  <img alt="Versión" src="https://img.shields.io/badge/versi%C3%B3n-2.0-a78bfa?style=for-the-badge&labelColor=0d1226">
  <img alt="Plataformas" src="https://img.shields.io/badge/Windows%2010%2F11%20%C2%B7%20Raspberry%20Pi%205-fb7185?style=for-the-badge&labelColor=0d1226">
</p>

---

## Qué es Tunti

**Tunti** es un agente AI para el ordenador: un chat que, cuando le pides algo, **actúa de verdad**. Abre programas, usa el ratón y el teclado (con tu permiso), lee y edita archivos, busca en la web, escribe código, webs y juegos, crea imágenes, vídeos y modelos 3D, trabaja en Unreal Engine y controla el PC y el teléfono.

El mismo motor corre en tres sitios:

| Dónde | Qué es |
|---|---|
| **Tunti para PC** | App para Windows 10/11: el agente completo, con la **oficina AI en 3D**. |
| **Tunti Brain** | El Tunti siempre encendido de casa, en Raspberry Pi 5: lo llamas por su nombre, responde con voz, ve con la cámara, controla los teléfonos. |
| **Tunti Face** | Una pequeña pantalla táctil (ESP32) de escritorio que habla con el PC y con el Brain. |

También hay **app para el teléfono** (una PWA servida por el PC o el Brain) y un **pendrive USB** para la demo y la instalación sin conexión.

> **Sin costes ocultos.** Tunti usa una cadena de AI **gratuitas y sin claves** (Kilo, MiniCPM, Pollinations…), con un motor local de reserva siempre incluido. Sin cuenta AI, sin tarjeta, sin créditos.

---

## Descarga

| Qué | Archivo | Notas |
|---|---|---|
| **Tunti para PC** | [`Tunti-Setup-2.0.1.exe`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Setup-2.0.1.exe) | Windows 10/11 64 bits · **1,73 GB** (incluye el motor offline) |
| **Tunti Brain** | [`Tunti-Raspberry-2.0.1.tar.gz`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Raspberry-2.0.1.tar.gz) | Raspberry Pi 5 · Raspberry Pi OS 64 bits |
| Actualizaciones | [`update.json`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/update.json) | Feed firmado: Tunti se actualiza solo |

Huellas de la versión **2.0.1**:

```
Tunti-Setup-2.0.1.exe        SHA-256  CD26047FECA24678067312083B9757DD8182457FDAAC5CEC689993B1E8F78808
Tunti-Raspberry-2.0.1.tar.gz SHA-256  570DF44E9448B239DACC9C5D3FF09B316BBDBC327811058BB517BF3420954995
```

En Windows, para verificar: `Get-FileHash .\Tunti-Setup-2.0.1.exe -Algorithm SHA256`

> Los archivos están en **Hugging Face** (enlaces arriba) y en la web. En este repositorio **no hay binarios**: solo documentación e imágenes.

---

## Instalación en tres pasos

1. **Descarga** `Tunti-Setup-2.0.1.exe` y ábrelo. Windows muestra el aviso SmartScreen (la app no tiene certificado de firma de pago): *Más información → Ejecutar de todas formas*.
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
| [Instalación en la Raspberry](docs/es/INSTALL-RASPBERRY.md) | tar, `install.sh`, servicios, portal de configuración, Brain |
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

**¿Adónde van mis datos?** Se quedan en tu PC (`%APPDATA%\Tunti`). Las AI gratuitas reciben solo el texto de la petición, como cualquier chat online. Ningún servidor nuestro en medio.

**¿Puedo usarlo en varios PC?** El plan Base es 1 dispositivo, el Pro 3.

**¿Funciona en Mac o Linux?** Hoy Windows 10/11 y Raspberry Pi OS. El motor es Node/Electron: otros sistemas no están soportados oficialmente.

Más respuestas: **[docs/es/FAQ.md](docs/es/FAQ.md)**

---

- **Código de la web**: las páginas de <https://tunti.eu> están en [matteo-master/tunti-site](https://github.com/matteo-master/tunti-site) y Hostinger las publica en cada push.

## Estado del proyecto

- **Versión**: 2.0.1 (31 de diciembre de 2026), oficial para Windows; los demás sistemas están en Beta.
- **Actualizaciones**: automáticas y firmadas (Hugging Face → web → servidor de descarga).
- **Bugs y propuestas**: abre una [issue](https://github.com/matteo-master/tunti/issues) con la versión y lo que ha pasado. Los logs están en `%APPDATA%\Tunti\logs` (las claves ya están ocultas).

---

<p align="center">
  <b>VOLTALUNA</b> · Desarrollado en Barcelona · <a href="https://tunti.eu">tunti.eu</a><br>
  <sub>Este repositorio contiene solo documentación, imágenes y enlaces: ningún código del proyecto, ningún instalador.</sub>
</p>

## Novedades de la 2.0.1

Si una petición necesita un programa que falta, como un compilador de C++, Tunti lo dice y pregunta antes de instalarlo, en lugar de buscar por todo el disco. Los comandos que instalan un programa piden antes tu sí, y Detener cierra también los programas iniciados. Los paquetes añadidos con pip o npm todavía no pasan por esta pregunta.

## Novedades 2.0

Primera versión oficial para Windows. Un oído nuevo para las órdenes por voz, que trabaja en el PC. En los PC adecuados Tunti descarga solo, en segundo plano, un modelo de IA local más capaz (2,15 GB): se puede pausar, cancelar o quitar en Ajustes › Modelos locales. Allí está también «Solo en este PC», que apaga las IA y los servicios en línea.

## Version 1.9.61

Z-Image y Wan 2.2 se pueden instalar localmente desde ajustes en equipos compatibles; tambien hay un modelo Wan Q4 opcional. En las pruebas los videos locales son cortos (480x480, aproximadamente un segundo). El preset MiniMax M4 de Tokenator requiere una clave propia y tiene una cuota gratuita limitada.

## Version 1.9.61

Busca ajustes y abre directamente la pestana correspondiente.
