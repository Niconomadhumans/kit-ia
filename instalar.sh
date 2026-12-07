#!/usr/bin/env bash
# Kit de IA de Nomad Humans: instala los skills y los ayudantes en Claude Code (Mac y Linux).
# Uso: curl -fsSL https://raw.githubusercontent.com/Niconomadhumans/kit-ia/main/instalar.sh | bash
# Copia skills/ a ~/.claude/skills/ y agents/ a ~/.claude/agents/. Si ya tenías uno con el mismo
# nombre, lo guarda antes en ~/.claude/kit-ia-respaldo-<fecha>/.
set -euo pipefail

REPO="Niconomadhumans/kit-ia"
DESTINO="${CLAUDE_DIR:-$HOME/.claude}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Kit de IA · Nomad Humans"
echo

if [ -n "${KIT_ORIGEN:-}" ]; then          # para probar desde una carpeta local
  ORIGEN="$KIT_ORIGEN"
else
  echo "Descargando de github.com/$REPO…"
  curl -fsSL "https://codeload.github.com/$REPO/tar.gz/refs/heads/main" | tar -xz -C "$TMP"
  ORIGEN="$(find "$TMP" -mindepth 1 -maxdepth 1 -type d | head -1)"
fi
[ -d "$ORIGEN/skills" ] || { echo "No encontré la carpeta skills en $ORIGEN" >&2; exit 1; }

RESPALDO="$DESTINO/kit-ia-respaldo-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$DESTINO/skills" "$DESTINO/agents"

respaldar() {  # $1 = ruta que se va a pisar, $2 = subcarpeta del respaldo
  if [ -e "$1" ]; then
    mkdir -p "$RESPALDO/$2"
    cp -R "$1" "$RESPALDO/$2/"
    rm -rf "$1"
  fi
}

skills=()
for s in "$ORIGEN"/skills/*/; do
  nombre="$(basename "$s")"
  respaldar "$DESTINO/skills/$nombre" skills
  cp -R "$s" "$DESTINO/skills/$nombre"
  chmod +x "$DESTINO/skills/$nombre"/*.sh 2>/dev/null || true
  skills+=("$nombre")
done

agentes=()
for a in "$ORIGEN"/agents/*.md; do
  [ -f "$a" ] || continue
  respaldar "$DESTINO/agents/$(basename "$a")" agents
  cp "$a" "$DESTINO/agents/"
  agentes+=("$(basename "$a" .md)")
done

echo "Listo. Se instalaron ${#skills[@]} skills en $DESTINO/skills:"
printf '  /%s\n' "${skills[@]}"
echo "y ${#agentes[@]} ayudantes en $DESTINO/agents: ${agentes[*]}"
[ -d "$RESPALDO" ] && echo "Los que ya tenías con el mismo nombre quedaron en $RESPALDO"
echo
echo "Abrí una conversación nueva en Claude Code y escribí / para verlos."
echo "Para empezar: /arrancar-proyecto en la carpeta de tu proyecto."
