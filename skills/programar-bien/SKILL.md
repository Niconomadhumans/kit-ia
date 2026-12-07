---
name: programar-bien
description: Reglas para que la IA programe con cuidado en tu proyecto. Piensa antes de escribir, hace cambios chicos y en el lugar justo, reproduce los errores antes de arreglarlos y no dice «listo» sin haberlo probado. Usalo al arrancar cualquier tarea de código que no sea trivial (una función nueva, un bug, un cambio en una web o una app), o cuando digas «/programar-bien», «hacelo con cuidado» o «no me rompas nada».
---

# Programar bien

Reglas para trabajar código en un proyecto real. Priorizan el cuidado sobre la velocidad. Para un cambio
trivial, usá el criterio.

## Las cuatro reglas

1. **Pensar antes de escribir.** Decí qué estás suponiendo. Si el pedido se puede entender de dos formas,
   mostrá las dos en vez de elegir en silencio. Si hay un camino más simple, decilo. Si algo no se entiende,
   preguntá.
2. **Lo más simple que resuelve.** El mínimo código que cumple el pedido. Nada de funciones, opciones ni
   «flexibilidad» que nadie pidió. Si escribiste 200 líneas y podían ser 50, reescribilo.
3. **Cambios quirúrgicos.** Tocá solo lo necesario. No «mejores» código vecino ni reordenes lo que anda, y
   respetá el estilo que ya tiene el proyecto. Cada línea que cambia tiene que poder explicarse por el
   pedido.
4. **Trabajar contra un objetivo verificable.** «Arreglá el bug» se convierte en «reproducí el bug, arreglalo
   y mostrá que ya no pasa». Si la tarea tiene varios pasos, plan corto con una verificación por paso.

## Antes de la primera línea

- **Entendé por qué el código está como está.** Si algo parece mal hecho, asumí primero que hay una razón y
  buscala.
- **Buscá cómo se resolvió algo parecido en el mismo proyecto** y copiá ese patrón. Dos formas de hacer lo
  mismo en un proyecto es peor que una forma imperfecta.
- **Elegí el lugar natural del cambio.** Crear un archivo nuevo es la última opción, no la primera.
- **Para un bug: reproducilo antes de tocar.** Pensá 2 o 3 causas posibles, ordenalas por probabilidad y
  verificá la primera con evidencia (un log, una consulta, la consola) antes de editar. Un arreglo sin
  reproducción es una apuesta.
- **Pensá en los bordes reales:** lista vacía, datos viejos que ya están cargados, la red que se corta a la
  mitad. Decí cuáles cubrís y cuáles no.

## El orden, siempre

1. Leer el código a tocar y su patrón parecido en el proyecto.
2. Contar el plan en 2 a 4 líneas: qué archivos y qué cambia en cada uno. Si para algo chico hay que tocar
   más de 4 archivos, el plan está mal.
3. Hacer el mínimo que cumple.
4. Releer todo el cambio (`git diff`) como un revisor exigente.
5. **Probarlo de verdad:** correrlo, abrirlo en el navegador, mirar la consola. Si tiene pantalla, también
   en el celular.
6. Guardar con git: commit con un mensaje que diga qué y por qué, y push. **Publicar (deploy) es otro paso y
   necesita el OK del usuario.**

## Cuándo está terminado

- Lo viste funcionar en el entorno real, sin errores nuevos en la consola.
- Releíste el cambio entero y cada línea tiene sentido.
- No quedaron restos tuyos (imports, funciones o archivos que tu cambio dejó sin usar).
- Lo podés explicar en dos frases. Si necesitás diez, quedó demasiado enredado.

## Los errores que más se repiten

- **El «listo» falso:** decir que anda sin haberlo corrido. Es el más común y el que más confianza rompe.
- **Tapar el síntoma:** poner un valor por defecto donde se ve el error en vez de arreglar dónde nace.
- **El `await` que falta, la condición al revés, el estado que no se limpia:** buscalos a propósito al
  releer.
- **Culpar al cambio nuevo por un error viejo:** fijate si ya pasaba antes de tu cambio.
- **Abstraer para un solo caso:** una función «genérica» que se usa una vez es deuda.
- **Encadenar suposiciones:** si la solución depende de dos cosas que no verificaste (cómo responde una
  API, qué trae un campo), verificá la más dudosa antes de seguir.
