# Instalar Tunti en Windows

**Requisitos**

| Elemento | Mínimo | Recomendado |
|---|---|---|
| Sistema | Windows 10 64 bits | Windows 11 64 bits |
| Memoria | 8 GB | 16 GB |
| Disco | 2,5 GB libres | 5 GB (los modelos locales son opcionales) |
| Red | necesaria para las AI online | — |
| Tarjeta gráfica | cualquiera | una GPU ayuda con los modelos locales |

---

## 1. Descarga

- Desde la web: <https://tunti.freedev.app> → **Descargar**
- O directamente: [`Tunti-Setup-1.9.28.exe`](https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/Tunti-Setup-1.9.28.exe) (1,69 GB)

Comprueba la huella (opcional pero recomendable):

```powershell
Get-FileHash .\Tunti-Setup-1.9.28.exe -Algorithm SHA256
# 7D4DEBD939DD493BFD98BB56A82867BEEAA8C1AAFD2DD4A1B3797190872B73C5
```

## 2. Instala

1. Doble clic en el instalador.
2. Windows muestra **SmartScreen** ("Windows ha protegido tu PC"): Tunti no tiene certificado de firma de pago, así que es normal. Pulsa **Más información → Ejecutar de todas formas**.
3. La instalación es silenciosa y rápida (~1 minuto). Tunti se instala en `%LOCALAPPDATA%\Programs\Tunti` (no hace falta ser administrador).
4. Al terminar se abre solo. Si no, busca **Tunti** en el menú Inicio.

> Instalar nunca borra tus chats: los datos viven en `%APPDATA%\Tunti` y sobreviven a las actualizaciones.

## 3. Licencia

Al primer arranque Tunti pide la licencia:

- **Prueba**: 7 días, una por PC, sin tarjeta. Pulsa *Probar gratis*.
- **Código**: pega el código que has recibido.
- **Cuenta**: entra con email o Google y Tunti obtiene sola la licencia de tu plan.

Sin licencia la app no arranca: es una decisión contra las copias pirata.

## 4. Primeros cinco minutos

1. **Nombre e idioma**: en *Ajustes → General* eliges el idioma y cómo quieres que te llame.
2. **Micrófono y altavoces** (opcional): sirven para el dictado y el modo Live.
3. **Prueba una orden**: *«abre el Bloc de notas y escribe la lista de la compra»*, o *«búscame 10 gimnasios en Barcelona con la web antigua»*.
4. El **control del ordenador** está **apagado** por defecto. Para que Tunti haga clic de verdad actívalo en *Ajustes → Control del ordenador*: pide permiso por cada chat y `Ctrl+Alt+Esc` (o el ratón en la esquina superior izquierda) lo detiene al instante.

## Actualizaciones

Tunti se actualiza **solo**: comprueba la versión firmada en Hugging Face, te pregunta si instalarla, la descarga, verifica sha512 y la firma, y se reinicia. No tienes que hacer nada.

Para comprobarlo a mano: *Ajustes → Actualizaciones*.

## Desinstalación

*Ajustes de Windows → Aplicaciones → Tunti → Desinstalar.* Los datos quedan en `%APPDATA%\Tunti`: bórralos solo si quieres empezar de cero (copia antes la carpeta `chats`).

---

## Problemas habituales

| Síntoma | Qué hacer |
|---|---|
| SmartScreen bloquea el instalador | *Más información → Ejecutar de todas formas* (no hay certificado de firma). |
| «Tunti necesita una licencia» | Activa la prueba gratis o pega tu código; si tienes cuenta, entra desde la web. |
| Las respuestas son lentas | Las AI gratuitas tienen colas y pausas (Pollinations ~30 s). Tunti pasa solo al servicio siguiente. |
| Un turno parece bloqueado | Pulsa **Stop**: desde la 1.9.19 se detiene al instante. Si no basta, reinicia Tunti: el historial se conserva. |
| El control del ordenador no hace clic | Comprueba el interruptor en Ajustes y que diste permiso al chat. |
| Disco lleno / la instalación falla | Hacen falta ~2,5 GB libres: el instalador incluye un motor offline de 1,1 GB. |
| Necesitas los logs para un informe | `%APPDATA%\Tunti\logs\tunti-AAAA-MM-DD.log` (las claves están ocultas). |

---

Vuelve al **[README](../../README.es.md)** · Más guías en **[docs/es](.)**
