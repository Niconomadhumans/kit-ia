---
name: transcribir
description: Pasa audios y videos a texto gratis y en tu compu con Whisper, sin subir nada a internet. Sirve para notas de voz de WhatsApp, reuniones, llamadas, entrevistas, clases, reels y videos, en español, inglés y casi cualquier idioma, y también para sacar subtítulos (.srt). La primera vez instala Whisper. Usalo cuando digas «transcribí», «pasá este audio a texto», «qué dice este audio/video», «sacale los subtítulos» o «/transcribir», o cuando te pasen un .mp3, .m4a, .ogg, .opus, .wav, .mp4 o .mov para trabajar con lo que se dice. Funciona en Claude Code (necesita la terminal).
---

# Transcribir audio y video con Whisper (local y gratis)

Whisper es el modelo de OpenAI para pasar voz a texto. Es de código abierto y corre en tu compu: no se
paga por minuto y el audio no sale de la máquina. Usamos **whisper.cpp**, la versión optimizada que en una
Mac con chip M transcribe una hora de audio en pocos minutos.

## 1. ¿Ya está instalado?

```bash
command -v whisper-cli ffmpeg; ls ~/.local/share/whisper/*.bin 2>/dev/null
```

Si aparecen `whisper-cli`, `ffmpeg` y al menos un `.bin`, pasá al paso 3.

## 2. Instalar (una sola vez)

Antes de instalar, contale al usuario qué vas a instalar y cuánto pesa, y esperá su OK.

**Mac** (necesita [Homebrew](https://brew.sh)):
```bash
brew install whisper-cpp ffmpeg
mkdir -p ~/.local/share/whisper
curl -L -o ~/.local/share/whisper/ggml-large-v3-turbo.bin \
  https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large-v3-turbo.bin
```

**Linux:** `ffmpeg` con el gestor de paquetes y `whisper-cli` compilado desde
https://github.com/ggml-org/whisper.cpp (siguiendo su README); el modelo se baja igual que en Mac.

**Windows:** la forma más simple es la versión en Python:
```powershell
winget install Gyan.FFmpeg
pip install -U openai-whisper
```
y se usa con `whisper archivo.mp3 --model turbo --language es --output_format txt`. El script de abajo es
solo para Mac y Linux.

**Qué modelo bajar:**

| Modelo | Pesa | Para qué |
|---|---|---|
| `ggml-large-v3-turbo.bin` | 1,6 GB | El recomendado: casi la calidad del más grande, mucho más rápido |
| `ggml-small.bin` | 466 MB | Compus viejas o con poco espacio; se equivoca más con nombres y ruido |

## 3. Transcribir

Usá el script que viene con este skill (convierte el formato, transcribe y limpia las repeticiones):

```bash
bash "<carpeta de este skill>/transcribir.sh" archivo.m4a              # texto (.txt al lado del audio)
bash "<carpeta de este skill>/transcribir.sh" -l en entrevista.mp3     # forzar idioma (por defecto lo detecta)
bash "<carpeta de este skill>/transcribir.sh" --srt video.mp4          # subtítulos .srt
bash "<carpeta de este skill>/transcribir.sh" carpeta/*.ogg            # varios a la vez
```

Acepta cualquier formato que lea ffmpeg (audios de WhatsApp `.opus`/`.ogg`, notas de voz `.m4a`, videos
`.mp4`/`.mov`). Si el modelo no está en la ruta de arriba, pasale la ruta con `-m /ruta/al/modelo.bin`.

## 4. Después de transcribir

La transcripción es un borrador hecho por una máquina. Antes de usarla:

1. **Leela entera** y corregí lo que claramente se escuchó mal, sobre todo nombres propios, marcas y
   números. Si no estás seguro, marcalo así: `[¿Martín?]`. No inventes lo que no se entiende.
2. **Contestá lo que pidió el usuario**: un resumen, las tareas que salieron, un acta (skill
   `acta-de-reunion`), la respuesta a ese audio o los subtítulos.
3. **Si el audio estaba muy bajo** y salió casi vacío, el script ya reintenta subiéndole el volumen. Si
   igual no alcanza, avisá.

## Cuidados

- Si la grabación tiene datos de otras personas (una reunión, un cliente), la transcripción también: no la
  subas a ningún lado ni la mandes sin que el usuario lo diga.
- Whisper a veces repite una frase en los silencios largos; el script saca las líneas repetidas seguidas.
- Para grabaciones de más de una hora, avisá que va a tardar unos minutos y corrélo en segundo plano.
