# Kit de IA · Nomad Humans

12 skills y 2 ayudantes para trabajar mejor con Claude. Son los mismos que usamos todos los días en
[Nomad Humans](https://nomadhumans.com), adaptados para cualquier negocio. Los regalamos en la charla
«La caja de herramientas» (Tulum, diciembre de 2026).

Un **skill** es un manual que Claude lee solo cuando le toca esa tarea. No tenés que acordarte de
usarlos: si pedís «pasá este audio a texto», Claude carga `transcribir` por su cuenta. También los
podés llamar a mano escribiendo `/` y el nombre.

## Instalar (un solo comando)

**Claude Code en Mac o Linux** (la app de escritorio o la terminal). Abrí la Terminal y pegá:

```bash
curl -fsSL https://raw.githubusercontent.com/Niconomadhumans/kit-ia/main/instalar.sh | bash
```

**Claude Code en Windows** (PowerShell):

```powershell
irm https://raw.githubusercontent.com/Niconomadhumans/kit-ia/main/instalar.ps1 | iex
```

Copia los skills a `~/.claude/skills/` y los ayudantes a `~/.claude/agents/`. Si ya tenías alguno con
el mismo nombre, lo guarda antes en un respaldo. Después abrí una conversación nueva.

**Como plugin de Claude Code** (se actualiza con un comando):

```bash
claude plugin marketplace add Niconomadhumans/kit-ia && claude plugin install kit-ia@nomad-humans
```

Con el plugin, los skills aparecen como `/kit-ia:nombre`. Para actualizar:
`claude plugin marketplace update nomad-humans`.

**Claude en la web o la app (claude.ai):** bajá los `.zip` de la carpeta [`web/`](web/) y subilos en
*Configuración → Capacidades → Skills*, uno por uno. Ahí funcionan los 7 que no necesitan la terminal.

## Qué trae

| Skill | Para qué | Dónde funciona |
|---|---|---|
| `ahorrar-tokens` | Opus piensa y revisa; Haiku busca y lee; Sonnet ejecuta. Gastás menos sin perder calidad | Claude Code |
| `transcribir` | Audios y videos a texto (o subtítulos) gratis y en tu compu, con Whisper | Claude Code |
| `editar-video` | Cortar, unir, pasar a vertical, comprimir, sacar fotos, logo y subtítulos, con FFmpeg | Claude Code |
| `mi-voz` | Arma tu guía de voz con textos tuyos y después escribe como vos | Code y web |
| `responder-clientes` | Respuestas cálidas que desactivan quejas sin admitir lo que te expone | Code y web |
| `borrador-primero` | Con Gmail, Calendar y compañía: prepara todo y nada sale sin tu «dale» | Code y web |
| `acta-de-reunion` | De una reunión a resumen, decisiones y tareas con responsable | Code y web |
| `proyecto-por-fases` | El estado de un proyecto largo, escrito para retomar sin perderse | Code y web |
| `programar-bien` | Reglas para que la IA programe con cuidado y no diga «listo» sin probar | Code y web |
| `seguridad-antes-de-publicar` | Claves en el código, archivos expuestos, permisos de la base | Code y web |
| `arrancar-proyecto` | El `CLAUDE.md` de tu proyecto, Git y respaldo en GitHub, desde el día uno | Claude Code |
| `publicar-barato` | Tu web o app en internet con Cloudflare + Supabase, gratis para arrancar | Claude Code |

Ayudantes (para `ahorrar-tokens`): **`explorador`** (Haiku, solo lee y busca) y **`ejecutor`** (Sonnet,
hace tareas ya definidas).

## Por dónde empezar

1. Abrí Claude Code en la carpeta de tu proyecto y escribí `/arrancar-proyecto`.
2. Pasale 15 textos tuyos a `/mi-voz` para que arme tu guía.
3. Mandale un audio de WhatsApp y pedile que lo pase a texto.

## Seguridad

Los skills son texto y dos scripts cortos (`instalar.sh` y `skills/transcribir/transcribir.sh`). Leelos
antes de instalar: es una buena costumbre con cualquier cosa que bajes de internet. Ningún skill manda,
publica ni borra nada sin tu OK.

## Licencia

MIT: usalos, cambialos y compartilos.
