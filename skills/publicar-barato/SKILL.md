---
name: publicar-barato
description: Publica una web, landing, portal o app chica en internet gratis o casi gratis, con Cloudflare (páginas y funciones) y Supabase (base de datos y login). Explica qué es cada pieza, arma la estructura, conecta el dominio y deja el deploy como un paso aparte. Usalo cuando digas «quiero publicar esto», «¿dónde lo subo?», «necesito una base de datos», «hosting barato», «conectar mi dominio», «/publicar-barato», o cuando un proyecto pase de estar en tu compu a tener que estar en internet.
---

# Publicar barato: Cloudflare + Supabase

Con dos servicios con plan gratis alcanza para la mayoría de los proyectos que arrancan: webs, landings,
formularios, portales internos, bots, reservas. Se paga recién cuando crece.

## Las piezas, en criollo

| Pieza | Qué es | Dónde |
|---|---|---|
| **Páginas** | La web en sí: HTML, CSS, imágenes. Se sirve desde servidores en todo el mundo | Cloudflare Pages |
| **Funciones (workers)** | Código que corre en el servidor: recibir un formulario, llamar a una API con una clave secreta, mandar un mail, un webhook | Cloudflare Workers o Pages Functions |
| **Base de datos** | Donde se guardan los datos (Postgres), con login de usuarios y permisos | Supabase |
| **Dominio** | `tunegocio.com` | Cualquier registrador; conviene manejar el DNS en Cloudflare |
| **Código y respaldo** | El historial de cambios | GitHub (repo privado) |

Los planes gratis cambian: antes de prometer un número (requests por día, tamaño de la base), revisá la
página de precios actual de cada servicio y decíselo al usuario con la fecha en que lo viste.

## Antes de publicar

1. **Git al día:** el proyecto en un repo privado de GitHub, con commit y push de lo último. Es el
   «deshacer» si algo sale mal.
2. **Seguridad:** corré el skill `seguridad-antes-de-publicar`. Sin excepción la primera vez.
3. **Secretos fuera del código:** las claves van como secretos del hosting (`wrangler secret put NOMBRE`), no
   en archivos.

## Pasos (la primera vez)

Explicale al usuario cada paso antes de hacerlo y pedile que cree él las cuentas: no crees cuentas a su
nombre ni pongas contraseñas.

1. **Cuentas:** Cloudflare, Supabase y GitHub (las crea el usuario).
2. **Herramienta de Cloudflare:** `npm install -g wrangler` y `wrangler login` (abre el navegador; lo
   aprueba el usuario).
3. **Web estática:** `wrangler pages project create NOMBRE` y después
   `wrangler pages deploy CARPETA --project-name NOMBRE`. Queda en `NOMBRE.pages.dev`.
4. **Base de datos:** proyecto nuevo en Supabase. En la web solo va la URL del proyecto y la clave pública;
   cada tabla con RLS activado y sus reglas.
5. **Función con secreto** (si hace falta): un worker (`wrangler init`) con la clave como secreto. La web le
   habla al worker y el worker al servicio externo; la clave nunca llega al navegador.
6. **Dominio:** en Cloudflare, agregar el dominio y cambiar los nameservers en el registrador. Después,
   en el proyecto de Pages, «Custom domains».

## Publicar es un paso aparte

- **Guardar (commit + push) no es publicar.** Se guarda seguido; se publica cuando está probado.
- **Antes de publicar:** probalo en tu compu (`wrangler pages dev CARPETA`), mirá la consola del navegador sin
  errores y probalo en el celular.
- **Pedí el OK del usuario antes de cada publicación** a producción. Podés publicar previews libremente
  (`--branch preview` da una URL aparte).
- **Después de publicar:** abrí la URL real y verificá que se ve lo nuevo. Después, la Parte 2 de
  `seguridad-antes-de-publicar` (que no se publiquen archivos de más).

## Errores típicos

- La web anda en tu compu y no publicada → rutas absolutas a archivos locales o una variable de entorno
  que no se cargó en el hosting.
- `permission denied` desde Supabase → a la tabla le falta el permiso o la regla de RLS.
- CORS bloqueado → el worker no permite el dominio de la web.
- Cambiaste algo y no se ve → caché del navegador; probá en una ventana privada.
