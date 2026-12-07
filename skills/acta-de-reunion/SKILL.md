---
name: acta-de-reunion
description: Convierte una reunión, llamada o nota de voz en un acta clara con resumen corto, decisiones, tareas con responsable y fecha, y temas abiertos, más la transcripción corregida. Acepta el audio o video (lo transcribe con el skill transcribir), una transcripción de Zoom, Meet o Teams, o notas sueltas. Usalo cuando digas «armá el acta», «resumí la reunión», «qué quedó de la llamada», «sacá las tareas de esta charla», «/acta-de-reunion», o cuando te pasen una grabación de una reunión.
---

# Acta de reunión

Un acta sirve si alguien que no estuvo la lee en un minuto y sabe qué se decidió y quién tiene que hacer
qué. Todo lo demás es secundario.

## 1. Conseguir el texto

- **Audio o video:** usá el skill `transcribir` (en Claude Code). En la web, pedí la transcripción.
- **Transcripción de Zoom, Meet o Teams:** usala tal cual; suele traer quién habló.
- **Notas sueltas:** sirven igual; el acta va a ser más corta.

Si no sabés quiénes estaban o la fecha, preguntalo junto con cualquier otra duda, en un solo mensaje.

## 2. Corregir la transcripción

Las máquinas se equivocan con nombres, marcas, números y palabras de otro idioma.

- Corregí lo que claramente se escuchó mal, sobre todo nombres propios y cifras.
- **Lo que no se entiende se marca, no se inventa:** `[inaudible]`, `[¿Martín o Marcelo?]`,
  `[¿15 o 50 mil?]`.
- Si se puede, separá por persona («Ana:», «Juan:»).
- No resumas acá: la transcripción va completa.

## 3. Armar el acta

```markdown
# [Título descriptivo y formal: el tema, no una pregunta]
[Fecha y hora] · [Participantes] · [Duración]

## Resumen corto
[3 a 5 líneas: de qué se habló y a qué se llegó.]

## Decisiones
- [Lo que quedó decidido, en una línea cada una.]

## Tareas
| Quién | Qué | Para cuándo |
|---|---|---|
| Ana | Mandar la cotización a Juan | viernes 12-dic |

## Temas abiertos
- [Lo que se habló y no se cerró, con quién lo tiene que resolver.]

## Transcripción
[La transcripción corregida.]
```

Reglas para armarla:

- **Distinguí lo decidido de lo charlado.** Si alguien dijo «capaz habría que…» y nadie lo cerró, va a
  «Temas abiertos», no a «Decisiones».
- **Cada tarea con dueño.** Si no quedó claro quién la hace, poné `[sin responsable]` y anotalo en temas
  abiertos. Si no hubo fecha, `[sin fecha]`: no la inventes.
- **Títulos formales**, nunca preguntas ni frases coloquiales.
- **Fechas absolutas:** «el viernes» se convierte en «viernes 12-dic» según la fecha de la reunión.
- **Citas textuales** solo si importa cómo se dijo, entre comillas y cortas.
- **Números y montos** tal cual se dijeron; si no cierran, marcalos.

## 4. Entregar

El acta completa. En Claude Code, guardala como `AAAA-MM-DD-tema.md` en la carpeta que use el usuario (si
no tiene una, proponé `actas/`). Al final, una línea: «¿La mando a los participantes?». Mandarla es otro paso
y necesita su OK (ver `borrador-primero`).

## Cuidados

Las reuniones tienen datos de otras personas. No subas el acta ni la transcripción a ningún lado, ni la
mandes, sin que el usuario lo pida para ese envío.
