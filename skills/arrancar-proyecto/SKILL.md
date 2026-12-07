---
name: arrancar-proyecto
description: Prepara una carpeta para trabajar con Claude Code como corresponde desde el día uno. Hace una entrevista corta y escribe el CLAUDE.md (el manual de tu negocio o proyecto para la IA), deja Git andando con respaldo en GitHub y ordena las carpetas. Usalo al empezar un proyecto nuevo, cuando una carpeta no tiene CLAUDE.md, o cuando digas «arrancá el proyecto», «armá el CLAUDE.md», «configurá esta carpeta», «/arrancar-proyecto».
---

# Arrancar un proyecto

Tres cosas hacen que la IA trabaje bien en un proyecto desde la primera conversación:

1. **`CLAUDE.md`**: el manual. Claude lo lee solo al abrir la carpeta, así no le explicás todo cada vez.
2. **Git + GitHub**: el historial de cada cambio y el respaldo. Es el «deshacer» de todo.
3. **Carpetas ordenadas**: que se sepa dónde va cada cosa y qué no se publica.

## 1. Entrevista (un solo mensaje, máximo 8 preguntas)

Si ya hay archivos en la carpeta, miralos primero y no preguntes lo que se ve.

1. ¿Qué es el proyecto o el negocio, en dos frases? ¿Para quién es?
2. ¿Qué querés construir o resolver con la IA acá?
3. ¿Quién va a usar lo que se construya (vos, tu equipo, tus clientes)?
4. ¿En qué idioma y con qué trato querés que te hable y que escriba para tus clientes?
5. ¿Qué herramientas usás hoy (planillas, CRM, web, WhatsApp, pagos)?
6. ¿Qué no se puede tocar o romper nunca? (datos de clientes, la web en producción, la contabilidad)
7. ¿Qué tiene que preguntarte siempre antes de hacer? (publicar, mandar mails, gastar plata)
8. ¿Sabés programar? (cambia cuánto te explica)

## 2. Escribir el CLAUDE.md

Corto: un manual de 40 líneas se lee y se cumple; uno de 400 se ignora. Lo que es detalle de un tema va en
un skill o en un documento aparte, con un link desde acá.

```markdown
# [Nombre del proyecto]

[Qué es, para quién, en 2-3 líneas.]

## Cómo trabajar conmigo
- Hablame en [idioma], con [trato]. No sé programar: explicame cada paso en simple.
- Antes de [publicar / mandar mails / borrar / gastar], preguntame. Lo demás, hacelo.
- Ante la duda, preguntá.

## El proyecto
- Qué hay en cada carpeta: [carpeta] = [qué].
- Cómo se corre: [comando].
- Dónde se publica: [hosting] (publicar es un paso aparte y con mi OK).

## Reglas que no se rompen
- [Lo que no se toca nunca.]
- Las claves y contraseñas nunca van en el código (van en `.env`, que no se sube).
- Git: después de cada cambio que funciona, commit y push.

## Estado
- Plan y siguiente paso: `planning/ESTADO.md` (si existe, leerlo primero).
```

Mostráselo al usuario antes de guardarlo y ajustalo con lo que diga.

## 3. Git y respaldo

Explicá en una línea qué es cada paso antes de hacerlo.

1. Si no hay Git: `git init`.
2. `.gitignore` con, como mínimo: `.env`, `.env.*`, `!.env.example`, `.dev.vars`, `node_modules/`,
   `.DS_Store`, `*.log` y cualquier carpeta de salidas pesadas.
3. Primer commit: `git add` de los archivos por nombre (no `git add -A` si hay algo que no revisaste) y
   `git commit -m "Arranque del proyecto"`.
4. **Respaldo en GitHub (con su OK):** si tiene la herramienta `gh` y sesión iniciada,
   `gh repo create NOMBRE --private --source . --push`. Siempre **privado** salvo que pida lo contrario. Si no
   tiene cuenta, que la cree él.
5. De acá en adelante: **commit y push juntos** después de cada cambio que funciona. Publicar en internet
   es otro paso.

## 4. Carpetas

Proponé una estructura simple según el proyecto (no la impongas):

```
CLAUDE.md
planning/      estado y plan (skill proyecto-por-fases)
docs/          lo que hay que saber del negocio: precios, políticas, clientes tipo
entregables/   lo que se genera para mostrar o mandar (fuera de Git si pesa)
```

## 5. Cerrar

Contale qué quedó hecho y sugerile el primer pedido concreto para probar el manual («pedile que te explique
el proyecto: si lo entiende, el CLAUDE.md está bien»).

## Reglas

- No crees cuentas ni pongas contraseñas por el usuario.
- No hagas público ningún repo sin que lo pida.
- No muevas ni borres archivos que ya existían: proponelo y esperá el OK.
