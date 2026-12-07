---
name: proyecto-por-fases
description: Parte un proyecto largo en fases y mantiene una carpeta planning/ que dice en todo momento en qué fase estás, qué la traba y cuál es el siguiente paso. Sirve para que cualquier conversación nueva retome sin perderse. Usalo cuando un proyecto va a llevar más de dos o tres sesiones, o cuando digas «armá el plan», «partí esto en fases», «¿en qué quedamos?», «no se entiende qué falta», «/proyecto-por-fases». Escribe documentos, no código.
---

# Proyecto por fases

En un proyecto largo, cada conversación nueva con la IA arranca sin memoria. Si el estado vive solo en tu
cabeza o en un chat viejo, se pierde tiempo (y tokens) reconstruyéndolo, y se repiten errores. Este skill
deja el estado escrito en el proyecto, en un formato que se lee en un minuto.

**No lo uses** para un cambio de una sesión, un bug puntual o un prototipo descartable: ahí es burocracia.

## La estructura

```
<proyecto>/planning/
  ESTADO.md          la pantalla: fecha, fase activa, qué traba, EL siguiente paso
  ROADMAP.md         todas las fases en una tabla, con estado y de qué dependen
  fases/01-nombre.md el detalle, SOLO de la fase activa y la siguiente
```

### ESTADO.md (ejemplo)

```markdown
# Estado — Tienda online · 9-dic-2026
Fase activa: 02 · Pagos con Mercado Pago (🟡 en curso)
Traba: ⛔ falta la cuenta de vendedor verificada (la pidió Ana el 5-dic)
Siguiente paso: probar el webhook de pago aprobado con la cuenta de prueba
Divergencias: el README dice que el carrito guarda en la base, pero guarda en el navegador (carrito.js:40)
```

### ROADMAP.md (ejemplo)

| Fase | Qué | Estado | Depende de | Terminada cuando… |
|---|---|---|---|---|
| 01 | Catálogo y carrito | 🟢 | — | se puede armar un carrito en el celular |
| 02 | Pagos | 🟡 | 01 | un pago de prueba llega y el pedido pasa a «pagado» |
| 03 | Mails al cliente | ⚪ | 02 | el cliente recibe la confirmación en su casilla |

## Cómo se arma

1. **Arrancá por lo que existe, no por el documento.** Mirá el código (`git log`, los archivos) y lo que
   esté escrito. Si algo figura como hecho y no existe, o al revés, anotalo en **Divergencias**: es el
   hallazgo más valioso.
2. **Ordená las fases por dependencia real**, no por lo que parece más importante.
3. **Cada fase dice qué NO entra.** Una fase sin exclusiones es una lista de deseos.
4. **Tareas verificables.** «Formulario que guarda en la tabla `contactos` y manda un mail que llega», no
   «mejorar el contacto».
5. **Cada fase cierra con una prueba de la persona que lo usa:** qué hace y qué tiene que ver en pantalla.
   «Los tests pasan» no alcanza.
6. **Solo la fase activa va en detalle.** Planificar fino la fase 7 es escribir ficción.
7. **Lo que traban otros, con nombre:** ⛔ qué falta, de quién y cuándo se pidió.

## Cómo se mantiene

- **Al arrancar una conversación:** leer `ESTADO.md` primero. Si la fecha es vieja, verificá contra el
  código antes de creerle.
- **Al cerrar una sesión:** una línea con fecha en la bitácora de la fase y, si cambió algo, actualizar
  `ESTADO.md`.
- **Al terminar una fase:** 🟢 en el roadmap y se arma el detalle de la siguiente. El archivo de la fase
  terminada no se borra: queda como registro.
- **`ESTADO.md` tiene UN solo siguiente paso**, el que más destraba. Si tiene cinco, no es un estado.

## Límites

- Este skill escribe documentos, no código.
- No inventa alcance: lo que se te ocurra a vos se **propone** y entra solo si el usuario dice que sí.
- Las fechas las decide el usuario. Podés avisar que una está en riesgo y por qué.
- Tip: si el proyecto tiene un `CLAUDE.md`, sumale una línea: «Estado del proyecto: `planning/ESTADO.md`
  (leerlo primero)». Así cada conversación lo encuentra sola.
