---
name: ahorrar-tokens
description: Reparte el trabajo entre modelos para gastar menos sin perder calidad. Opus piensa, decide y revisa; Haiku busca y lee; Sonnet ejecuta lo que ya está definido. Usalo en Claude Code para tareas de más de unos pocos pasos (construir una función, arreglar un bug que no sabés dónde está, revisar un proyecto, migrar algo). También cuando digas «ahorrá tokens», «modo económico», «que trabajen los chicos», «delegá» o «/ahorrar-tokens». Para una pregunta o un cambio de una línea no hace falta.
---

# Ahorrar tokens: Opus piensa, Sonnet y Haiku ejecutan

Cada modelo cobra distinto por token. Opus es el que mejor razona y el más caro. Sonnet hace muy bien
lo que ya está claro, y Haiku es el más rápido y barato para leer y buscar. Si Opus hace todo, pagás
precio de Opus también por leer cien archivos o por cambiar el mismo texto en veinte lugares.

Además, cada archivo que Opus lee le queda en el contexto hasta el final de la conversación. Mientras
más lleno está, más caro sale cada respuesta y peor razona. Cuando un ayudante lee por él, a Opus le
llega solo la conclusión.

**La regla:** lo que necesita juicio lo hace Opus. Lo que se puede explicar en un párrafo y verificar
después lo hace un modelo más barato.

## Antes de arrancar

- Esta sesión tiene que estar en **Opus** (`/model` → Opus). Si está en Sonnet, avisá una vez y seguí:
  el reparto también ahorra, aunque menos.
- **Un escalón más arriba: Fable.** Si la sesión está en Fable, Fable hace todo lo que acá dice «Opus»
  (entender, decidir, revisar) y los ayudantes siguen siendo los mismos. Es más caro: sirve para lo que
  Opus no resuelve.
- Los dos ayudantes vienen con este kit: **`explorador`** (Haiku) y **`ejecutor`** (Sonnet). Si no
  aparecen entre los agentes disponibles, usá la herramienta de subagentes con `model: "haiku"` o
  `model: "sonnet"` y el mismo pedido.

## Quién hace qué

| Trabajo | Quién | Por qué |
|---|---|---|
| Entender el pedido, hacer preguntas, decidir el enfoque | **Opus** | Equivocarse acá multiplica el costo de todo lo demás |
| Buscar dónde está algo, leer muchos archivos, resumir documentación o logs | **explorador** (Haiku) | Leer mucho es caro; a Opus le alcanza el resumen |
| Escribir código o texto con una especificación clara, cambios repetitivos, tests, correr comandos | **ejecutor** (Sonnet) | Ejecutar un plan claro no necesita al modelo más caro |
| Diseñar algo nuevo, la parte delicada (pagos, datos, seguridad), un bug que nadie entiende | **Opus** | Ahí está el valor del modelo grande |
| Revisar lo que hicieron los ayudantes y probarlo | **Opus** | La revisión nunca se delega |

## Cómo se trabaja

1. **Entender (Opus).** Leé el pedido. Si es ambiguo, preguntá antes de gastar nada. Si no sabés dónde
   está lo que hay que tocar, no abras archivos a ciegas: mandá al explorador.
2. **Explorar (explorador).** Pedile una pregunta concreta y que devuelva solo lo necesario: «¿En qué
   archivos se calcula el precio final? Devolvé ruta, línea y una frase por archivo. No pegues código
   salvo la función que lo calcula». Si hay varias preguntas independientes, mandá varios exploradores
   a la vez.
3. **Planificar (Opus).** Con lo que volvió, armá un plan corto: qué cambia, en qué archivo y cómo vas a
   saber que quedó bien. Si el cambio es chico, de un archivo o de menos de ~30 líneas, hacelo vos
   directamente: explicárselo a otro cuesta más que hacerlo.
4. **Ejecutar (ejecutor).** Dale una tarea por vez y bien acotada, con todo lo que necesita (ver «Cómo
   escribir el pedido»). Pueden ir varios ejecutores en paralelo solo si tocan archivos distintos.
5. **Revisar (Opus).** Leé el diff completo de lo que hizo el ejecutor como un revisor exigente. Corré
   la prueba o mirá el resultado en pantalla. Si algo está mal, corregilo vos si es chico; si es grande,
   devolvéselo al ejecutor con el error exacto.
6. **Contar (Opus).** Explicale al usuario qué se hizo, qué se probó y qué no.

## Cómo escribir el pedido a un ayudante

El ayudante arranca de cero: no vio esta conversación. Todo lo que no le escribas, no lo sabe.

```
Objetivo: [qué tiene que quedar hecho, en una frase]
Contexto: [lo que ya sabemos: archivos, decisiones tomadas, por qué]
Qué hacer: [pasos concretos]
Qué NO hacer: [no tocar otros archivos, no instalar nada, no commitear]
Cómo sé que terminó: [la prueba que tiene que pasar o lo que se tiene que ver]
Qué me devolvés: [formato corto: lista de archivos cambiados + resultado de la prueba]
```

## Cuándo NO delegar

- Preguntas, explicaciones, cambios de una o dos líneas.
- Cuando para explicarle la tarea al ayudante tenés que pegarle medio contexto.
- Decisiones de diseño, seguridad, plata o datos de clientes.
- Si el ayudante falló dos veces en lo mismo: hacelo vos.

## Señales de que se está gastando de más

- Opus leyendo archivo por archivo para buscar algo → explorador.
- Opus escribiendo lo mismo en muchos lugares → ejecutor.
- La conversación ya es muy larga → pedí un resumen del estado, y seguí en una conversación nueva con
  ese resumen.
- Un ayudante devuelve páginas de texto → el pedido no decía qué devolver.
