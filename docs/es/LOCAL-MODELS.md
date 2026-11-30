# Modelos locales (opcionales)

Tunti **no necesita** modelos locales: funciona con las AI gratuitas online y, sin internet, con el motor de reserva incluido en el instalador.

Si quieres un cerebro que corra **en tu PC**, en **Ajustes → Modelos locales** tienes un botón por modelo. Descargas solo lo que quieras, lo borras con un clic y el instalador sigue ligero (1,69 GB).

---

## Qué puedes descargar

| Modelo | Peso | Para qué | Notas |
|---|---|---|---|
| **Nemotron 3.5 Bolt E4B · Q4_K_XL** | 4,7 GB | escribir y razonar en local | 8B parámetros (4B activos), 64K de contexto, multilingüe |
| **Nemotron 3.5 Bolt E4B · Q4_K_M NVIDIA** | 5,8 GB | igual, cuantización oficial de NVIDIA |  |
| **Nemotron 3.5 Bolt E4B · IQ3_XXS** | 3,4 GB | la variante para PC con poca RAM | la que cabe junto al proyector en 16 GB |
| **Proyector de imágenes** (mmproj) | 0,5 GB | hace que Bolt **vea fotos** | versión Q8, la más ligera |
| **gemma3:4b** (Ollama) | 3,4 GB | visión local alternativa | más ligera y más rápida, se descarga desde Ollama |

Todos los modelos de Bolt tienen licencia abierta (openmdw-1.1): uso personal y comercial permitido.

## Requisitos de RAM (importante)

Un modelo local se carga **entero en memoria**. Aproximadamente:

| Qué usas | RAM libre necesaria |
|---|---|
| Solo texto, Bolt IQ3 | ~4 GB |
| Bolt IQ3 + proyector (visión) | ~5 GB |
| Bolt Q4 + proyector | ~6,5 GB |
| gemma3:4b (visión) | ~4 GB |

Si la RAM no llega Tunti **te lo dice** con un mensaje claro (*«RAM libre insuficiente: hacen falta unos X GB…»*) y, si hay, pasa solo a un modelo más ligero. Nunca se queda colgado.

> Consejo: cierra alguna pestaña del navegador antes de usar la visión local. En un PC de 16 GB con el navegador abierto, la combinación que funciona es **IQ3 + proyector Q8**.

## Cómo se descarga

1. **Ajustes → Modelos locales**
2. Pulsa **Download** en la fila que te interese: ves el progreso.
3. Para liberar espacio: **Remove**.

Desde el chat también puedes decir: *«descarga Nemotron Bolt»*, *«¿qué modelo local tienes?»*, *«libera el espacio»*.

## Cómo se usa

- **Visión**: adjunta una foto en el chat (o pide *«mira este pantallazo»*). Tunti usa primero las AI online que ven; si no hay, usa el modelo local.
- **Texto**: si las AI online no responden, Tunti prueba los motores locales disponibles, del más ligero al más grande.

Los archivos están en `%LOCALAPPDATA%\Tunti\models`. Puedes abrirla con el botón **Open folder**.

## Preguntas frecuentes

**¿Tengo que descargarlos?** No. Son para quien quiere privacidad total o trabajar sin conexión.

**¿Por qué Bolt a veces no responde?** El modelo es nuevo: en CPU es lento (10–40 segundos para una respuesta corta) y el proyector necesita bastante RAM. Si algo no aguanta, Tunti pasa a gemma3:4b y lo deja en el log.

**¿Puedo borrarlo todo?** Sí: **Remove** en cada fila. No queda nada en el sistema.

---

Vuelve al **[README](../../README.es.md)** · Más guías en **[docs/es](.)**
