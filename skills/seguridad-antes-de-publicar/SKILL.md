---
name: seguridad-antes-de-publicar
description: Revisa la seguridad de una web, app, formulario o API antes de publicarla y después de cada publicación. Cubre claves y contraseñas en el código, archivos que quedan públicos sin querer, permisos de la base de datos (Supabase y parecidas), formularios y endpoints. Usalo antes de publicar algo por primera vez, al conectar una base de datos o un pago, cuando digas «revisá la seguridad», «¿esto es seguro?», «antes de publicar», «/seguridad-antes-de-publicar», y cada vez que escribas código que reciba datos de afuera o maneje claves.
---

# Seguridad antes de publicar

Lo que publicás en internet lo encuentran solo. Hay programas que recorren todos los sitios nuevos en
menos de una hora y lo primero que piden es el archivo de claves (`/.env`). No hace falta que alguien te
conozca: alcanza con que esté publicado.

Este skill tiene dos partes: **revisar el código** antes de publicar y **revisar lo publicado** después.

## Parte 1 — Revisar el código

### 1. Claves y contraseñas (lo más grave y lo más común)

- **Nunca en el código.** Las claves de API, tokens, contraseñas y claves de pago van en variables de
  entorno o en el gestor de secretos del hosting (Cloudflare, Vercel, Netlify), nunca escritas en un archivo.
- Buscalas en todo el proyecto:
  ```bash
  grep -rnE "(sk_live|sk_test|service_role|api[_-]?key|secret|password|token)\s*[:=]" --exclude-dir=node_modules .
  git log -p | grep -nE "sk_live|service_role|BEGIN PRIVATE KEY" | head
  ```
- `.env`, `.dev.vars` y parecidos tienen que estar en `.gitignore`. Dejá un `.env.example` con los nombres
  de las variables, sin los valores.
- **Si una clave ya se subió a git o se publicó, borrarla no alcanza:** queda en el historial. Hay que
  **rotarla** (generar una nueva en el servicio y anular la vieja). Avisale al usuario ya.
- En el navegador solo puede ir la clave **pública** (en Supabase, la `anon`/`publishable`). La clave de
  servicio (`service_role`) nunca va en nada que llegue al navegador.

### 2. Quién puede leer y escribir los datos

- **Todo lo que toca datos se valida en el servidor.** Esconder un botón en la pantalla no protege nada: se
  puede llamar a la API directo.
- **Supabase:** cada tabla con **RLS activado** y reglas que digan quién ve qué. Probalo de verdad: pedí los
  datos con la clave pública y sin sesión. Tiene que volver vacío o con error.
- Ojo: **RLS filtra filas, no columnas.** Si la tabla tiene columnas privadas, un `select=*` con la clave
  pública las puede mostrar.
- **Las vistas de Postgres se saltean el RLS** salvo que se creen con `security_invoker`. Probalas igual.
- Si una tabla nueva devuelve `permission denied` desde la API, le falta el permiso (`GRANT`). Dalo mínimo:
  `anon` solo si es pública de verdad.

### 3. Formularios y endpoints

- **Validá todo lo que entra** (tipo, largo, formato) en el servidor.
- **Consultas parametrizadas**, nunca SQL armado pegando texto del usuario.
- **Escapá lo que mostrás.** Texto del usuario metido con `innerHTML` permite inyectar código.
- **Límite de intentos** en login, formularios de contacto y pagos (en Cloudflare: Rate Limiting Rules).
  Sin eso, un bot te llena la base o te manda mil mails.
- **CORS:** solo tu dominio, nunca `*` en endpoints con datos.

### 4. Pagos

Nunca confíes en el precio que manda el navegador: el monto se calcula en el servidor. Confirmá el pago con
el webhook del procesador (Stripe, Mercado Pago), firmado, no con la página de «gracias».

### 5. Un control que no puede verificar, bloquea

Si algo falla al revisar permisos (no se pudo leer la sesión, la API no contestó), la respuesta es «no»,
nunca «pasá». Probá cada control con un caso que **tiene** que bloquear, no solo con el que anda.

## Parte 2 — Revisar lo publicado (después de cada publicación)

Revisar el código no alcanza: hay que mirar **lo que de verdad sirve el dominio**.

```bash
for r in /.env /.dev.vars /.git/config /wrangler.toml /package.json /.DS_Store /backup.sql; do
  printf "%-16s " "$r"; curl -s -o /dev/null -w "%{http_code} %{size_download}\n" "https://TU-DOMINIO$r"
done
```

- **No te fíes del código 200.** Muchos hostings devuelven la página de inicio para cualquier ruta que no
  existe. Compará el tamaño con el de la home: si es distinto, ese archivo está publicado y hay que sacarlo.
- **Ningún subdominio es secreto.** Cada certificado HTTPS queda en un registro público que los bots leen
  en vivo. Lo que no es público (staging, paneles, previews) tiene que pedir login por sí mismo, nunca
  «nadie sabe la URL».

## Cómo entregar la revisión

Una lista ordenada por gravedad: 🔴 arreglar antes de publicar · 🟡 arreglar pronto · 🟢 bien. Cada punto
con archivo y línea, qué puede pasar en una frase y cómo se arregla. Si encontrás una clave expuesta, eso
va primero y con la instrucción de rotarla.

No arregles nada sin mostrar antes la lista, salvo que el usuario te lo pida.
