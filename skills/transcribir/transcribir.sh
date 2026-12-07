#!/usr/bin/env bash
# Transcribe audios y videos con whisper.cpp (whisper-cli), en la compu, sin internet.
# Uso: transcribir.sh [-l es|en|auto] [-m modelo.bin] [--srt] archivo [archivo...]
# Deja <archivo>.txt (o .srt) al lado de cada archivo original.
set -euo pipefail

IDIOMA="auto"
MODELO="${WHISPER_MODELO:-}"
FORMATO="txt"
ARCHIVOS=()

while [ $# -gt 0 ]; do
  case "$1" in
    -l) IDIOMA="$2"; shift 2 ;;
    -m) MODELO="$2"; shift 2 ;;
    --srt) FORMATO="srt"; shift ;;
    -h|--help) sed -n 2,4p "$0"; exit 0 ;;
    *) ARCHIVOS+=("$1"); shift ;;
  esac
done

[ ${#ARCHIVOS[@]} -gt 0 ] || { echo "Falta el archivo. Uso: transcribir.sh [-l es] [--srt] archivo" >&2; exit 1; }
command -v ffmpeg >/dev/null || { echo "Falta ffmpeg (Mac: brew install ffmpeg)" >&2; exit 1; }
WHISPER="$(command -v whisper-cli || true)"
[ -n "$WHISPER" ] || { echo "Falta whisper-cli (Mac: brew install whisper-cpp)" >&2; exit 1; }

if [ -z "$MODELO" ]; then
  for m in ~/.local/share/whisper/ggml-large-v3-turbo.bin ~/.local/share/whisper/ggml-*.bin; do
    [ -f "$m" ] && { MODELO="$m"; break; }
  done
fi
[ -n "$MODELO" ] && [ -f "$MODELO" ] || { echo "No encontré el modelo. Bajalo a ~/.local/share/whisper/ (ver SKILL.md)" >&2; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

transcribir_una() {  # $1 = archivo, $2 = filtro de audio opcional
  local filtro=()
  [ -n "${2:-}" ] && filtro=(-af "$2")
  ffmpeg -y -loglevel error -i "$1" ${filtro[@]+"${filtro[@]}"} -ar 16000 -ac 1 "$TMP/a.wav"
  "$WHISPER" -m "$MODELO" -l "$IDIOMA" -np "-o$FORMATO" -of "$TMP/salida" -f "$TMP/a.wav" >/dev/null 2>&1
}

for f in "${ARCHIVOS[@]}"; do
  [ -f "$f" ] || { echo "No existe: $f" >&2; continue; }
  destino="${f%.*}.$FORMATO"
  echo "Transcribiendo: $f"
  transcribir_una "$f"
  # Si salió casi vacío, el audio estaba muy bajo: se reintenta subiéndole el volumen.
  if [ "$FORMATO" = "txt" ] && [ "$(wc -c < "$TMP/salida.txt")" -lt 15 ]; then
    transcribir_una "$f" "dynaudnorm=f=150:g=15,volume=6dB"
  fi
  if [ "$FORMATO" = "txt" ]; then
    # Whisper a veces repite la misma frase en los silencios: se saca la línea igual a la anterior.
    awk '{k=tolower($0); gsub(/[^[:alnum:]]+/," ",k); if (k!="" && k==p) next; print; if (k!="") p=k}' \
      "$TMP/salida.txt" > "$destino"
  else
    cp "$TMP/salida.$FORMATO" "$destino"
  fi
  echo "  → $destino"
done
