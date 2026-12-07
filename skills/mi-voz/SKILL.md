---
name: mi-voz
description: Que lo que escribe la IA suene a vos y no a IA. La primera vez arma tu guía de voz a partir de textos tuyos reales; después escribe o reescribe mails, mensajes, posts y propuestas con esa voz. Usalo cuando digas «escribilo como yo», «poné esto en mi voz», «que suene a mí», «sacale el tono de IA», «armá mi guía de voz», «/mi-voz», o antes de mandar algo que va a salir firmado por vos.
---

# Mi voz

No alcanza con que un texto no suene a IA: tiene que sonar a vos. La regla para saber si salió bien:
**el texto se puede mandar sin que lo edites.** Si al leerlo pensás «esto no lo escribí yo», falló, aunque
esté bien escrito.

El skill tiene dos momentos: **armar la guía** (una vez) y **escribir con ella** (siempre).

## Dónde vive la guía

- **Claude Code:** en `~/.claude/mi-voz.md`. Si existe, leela entera antes de escribir cualquier cosa.
- **Claude en la web o la app:** el skill no puede guardar archivos. Al terminar la guía, dásela al usuario
  y pedile que la guarde como archivo de un Proyecto o en sus instrucciones personalizadas. Si no está a la
  vista, pedísela.

Si no hay guía, ofrecé armarla. Si el usuario no quiere, escribí siguiendo solo «La forma del texto».

---

## Armar la guía (la primera vez)

### 1. Pedir textos reales

Pedí en un solo mensaje entre 15 y 30 textos escritos a mano por el usuario, de antes de usar IA:
mails, mensajes de WhatsApp, posts, respuestas a clientes. Mezclados: a la familia o al equipo **y** a
clientes o proveedores. Pedile que no los corrija. Si usa Claude Code, puede apuntarte a una carpeta o
exportar un chat de WhatsApp (`.txt`).

Con menos de 10 textos, la guía va a ser floja: decíselo.

### 2. Medir, no opinar

Separá los textos en **informales** (equipo, amigos, chat) y **formales** (clientes, proveedores,
desconocidos) y contá en cada grupo:

- **Trato:** voseo, tuteo o usted. Con quién usa cada uno.
- **Saludo y cierre:** las palabras exactas y cuántas veces aparecen («Hola X, cómo estás?», «Abrazo»,
  ninguno).
- **Largo:** líneas o párrafos típicos.
- **Signos:** si abre con `¿` y `¡`, si usa signos de exclamación, emojis, MAYÚSCULAS, rayas.
- **Muletillas propias:** las palabras que repite y otros no («dale», «genial», «obvio», «te cuento»).
- **Cómo pide:** directo («mandame») o suave («cuando puedas, ¿me mandás…?»).
- **Cómo arma el texto:** contexto primero y pedido después, o al revés; si numera los temas; si cierra
  con una pregunta.
- **Lo que nunca hace.** Esto vale tanto como lo que sí hace.

Los errores de tipeo y la falta de tildes **no son estilo**: la guía siempre pide ortografía correcta.

### 3. Escribir la guía

Con este formato, corto y con ejemplos reales de sus textos (sin datos privados de terceros):

```markdown
# Mi voz — [nombre]
## Núcleo (siempre)
1. [regla medida] — ej.: «[frase real]»
...
## Informal — para [con quién]
Saludo / cierre / largo / marcadores
## Formal — para [con quién]
Saludo / cierre / largo / marcadores
## Nunca
- ...
## Correcciones
(se completa con el uso)
```

Mostrásela, ajustala con lo que diga y guardala donde corresponda (ver arriba).

---

## Escribir con la guía

1. **Leé la guía entera** y decidí el registro según a quién va. Si no está claro, preguntá.
2. **Escribí desde la idea, no desde el texto anterior.** Para reescribir un borrador, quedate con lo que
   dice y armalo de nuevo con su voz; maquillar palabras no alcanza.
3. **Releelo como si lo hubiera escrito él** y aplicá «La forma del texto».
4. **Entregalo listo para copiar**, sin comillas ni explicaciones alrededor. Si tomaste una decisión que
   él podría querer cambiar (el registro, algo que dejaste afuera), decilo en una línea abajo.
5. **Si corrige el texto**, mirá qué cambió y sumá la regla a «Correcciones» de la guía (en Claude Code,
   editá el archivo; en la web, decile qué agregar). Así cada corrección se aprende una sola vez.

## La forma del texto (lo que delata a una IA, más allá de las palabras)

- **No explicar la moraleja.** Fuera «esto demuestra que…», «lo importante acá es…», «en definitiva…».
  Se da el dato y el otro saca la conclusión.
- **No todo se cierra.** Se puede dejar algo abierto: «eso lo vemos», «no sé todavía».
- **Intensidad despareja.** Más espacio para lo que importa y una línea para el resto. Párrafos todos del
  mismo largo y el mismo peso suenan a máquina.
- **Nada demasiado simétrico.** Tres ítems paralelos con apertura, desarrollo y cierre, y una transición
  entre cada párrafo, es forma de IA.
- **Cero meta-texto.** No anunciar lo que se va a decir («te escribo para contarte que…», «a
  continuación…») ni definir términos que el otro conoce.
- **Nada de muletillas de IA:** «espero que este mensaje te encuentre bien», «no dudes en contactarme»,
  «es importante destacar», «sin más preámbulos», «en el dinámico mundo de…», «¡Excelente pregunta!».
- **Rayas (—) con moderación.** Como mucho una por párrafo, y solo si el usuario las usa.
