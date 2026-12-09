---
name: editar-video
description: Edita videos con FFmpeg desde la terminal, sin abrir ningún editor. Corta, une clips, pasa de horizontal a vertical para reels, convierte formatos (.mov a .mp4), comprime para mandar por WhatsApp o mail, saca fotos del video, separa o quita el audio, empareja el volumen de la voz, acelera o pone en cámara lenta, agrega tu logo y suma subtítulos. La primera vez instala FFmpeg. Usalo cuando digas «cortá este video», «uní estos clips», «pasalo a vertical», «achicá este video», «convertilo a mp4», «sacale el audio», «ponele mi logo», «ponele los subtítulos» o «/editar-video», o cuando te pasen un .mp4, .mov o .m4v para cambiarlo. Funciona en Claude Code (necesita la terminal).
---

# Editar video con FFmpeg

FFmpeg es el programa gratis y abierto que está debajo de casi todo lo que toca video. No tiene
ventanas: se maneja con comandos, así que el usuario dice qué quiere y vos escribís el comando.

## 1. ¿Está instalado?

```bash
ffmpeg -version && ffprobe -version
```

Si no está, contale al usuario qué vas a instalar (FFmpeg, unos 100 MB con lo que necesita) y esperá su OK:

| Sistema | Comando |
|---|---|
| Mac (necesita [Homebrew](https://brew.sh)) | `brew install ffmpeg` |
| Windows | `winget install Gyan.FFmpeg` (después hay que cerrar y abrir la terminal) |
| Linux | `sudo apt install ffmpeg` (o el gestor de paquetes de tu distribución) |

Si ya instalaron Whisper con el skill `transcribir`, FFmpeg ya está.

## 2. Antes de tocar nada

1. **Mirá el video** con ffprobe: duración, tamaño, cuadros por segundo, si tiene audio y si está rotado.
   ```bash
   ffprobe -v error -show_entries format=duration,size:stream=codec_type,codec_name,width,height,r_frame_rate:stream_side_data=rotation -of compact video.mp4
   ```
2. **Nunca pises el original.** El resultado va a un archivo nuevo al lado, con un nombre que diga qué
   se hizo (`video-corto.mp4`, `video-vertical.mp4`). Si el usuario pide reemplazarlo, que lo confirme.
3. **Si va a tardar** (videos largos o en 4K), avisá antes cuánto puede llevar y probá primero con
   10 segundos agregando `-t 10` al comando.

## 3. Recetas

Todas dejan un `.mp4` que se ve en cualquier lado (teléfono, WhatsApp, Instagram, la web). La base es
la misma: video H.264 en `yuv420p`, audio AAC a 48 kHz y `-movflags +faststart` para que arranque rápido
en la web. Donde dice `CALIDAD`, usá `-c:v libx264 -crf 20 -preset medium -pix_fmt yuv420p -c:a aac -b:a 160k -ar 48000 -movflags +faststart`.

### Cortar un tramo
```bash
ffmpeg -ss 12 -to 42 -i video.mp4 CALIDAD video-corto.mp4
```
Corta exacto del segundo 12 al 42 (también acepta `00:01:05`). Es más rápido con `-c copy` en lugar de
`CALIDAD`, pero el corte cae en el cuadro clave más cercano y puede correrse uno o dos segundos.

### Unir clips
Si son del mismo teléfono o cámara (mismo tamaño y formato), sin volver a procesar:
```bash
printf "file '%s'\n" clip1.mp4 clip2.mp4 clip3.mp4 > lista.txt
ffmpeg -f concat -safe 0 -i lista.txt -c copy unidos.mp4
```
Si vienen de lugares distintos, primero llevá cada uno al mismo tamaño y velocidad (cambiá `1080:1920`
por `1920:1080` si el resultado es horizontal) y después unilos como arriba:
```bash
ffmpeg -i clip1.mov -vf "scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2,fps=30,setsar=1" CALIDAD clip1-listo.mp4
```
Un clip sin audio rompe la unión: agregale silencio con `-f lavfi -i anullsrc=r=48000:cl=stereo -shortest`.

### De horizontal a vertical (reels, historias, TikTok)
Recortando el centro (llena la pantalla, se pierden los costados):
```bash
ffmpeg -i video.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920,setsar=1" CALIDAD video-vertical.mp4
```
Para correr el recorte hacia un lado, agregá la posición: `crop=ih*9/16:ih:0:0` es el borde izquierdo.
Entero, con el mismo video desenfocado de fondo (no se pierde nada):
```bash
ffmpeg -i video.mp4 -filter_complex "[0:v]split[a][b];[a]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=20:2[fondo];[b]scale=1080:-2[frente];[fondo][frente]overlay=(W-w)/2:(H-h)/2,setsar=1" CALIDAD video-vertical.mp4
```
Antes de elegir, sacá una foto del medio del video (ver «Fotos») y fijate dónde está lo importante.

### Convertir de formato (.mov, .avi, .mkv, .m4v a .mp4)
```bash
ffmpeg -i video.mov CALIDAD video.mp4
```
Si el video viene de un iPhone en HDR y después de convertirlo se ve lavado o gris, avisale al
usuario: es el HDR. La solución más simple es exportarlo desde el teléfono con HDR apagado
(Ajustes › Cámara › Grabar video › HDR).

### Comprimir (WhatsApp, mail, la web)
Bajar a 720p y apretar la calidad suele dejar un video de 2 GB en menos de 100 MB:
```bash
ffmpeg -i video.mp4 -vf "scale=-2:720" -c:v libx264 -crf 28 -preset slow -pix_fmt yuv420p -c:a aac -b:a 96k -ar 48000 -movflags +faststart video-liviano.mp4
```
Para un tamaño exacto, calculá el bitrate: `kbps de video = (MB deseados × 8192 ÷ segundos) − 96` y usá
`-b:v <ese número>k` en lugar de `-crf 28`. `-crf` va de 18 (casi igual al original) a 32 (se nota).

### Fotos del video
```bash
ffmpeg -ss 00:00:10 -i video.mp4 -frames:v 1 -q:v 2 foto.jpg            # una foto, en el segundo 10
mkdir -p fotos && ffmpeg -i video.mp4 -vf fps=1/5 -q:v 2 fotos/%03d.jpg  # una cada 5 segundos
```

### Audio: sacarlo, separarlo o emparejarlo
```bash
ffmpeg -i video.mp4 -an -c:v copy video-sin-audio.mp4          # quitar el audio
ffmpeg -i video.mp4 -vn -c:a aac -b:a 160k audio.m4a           # quedarse solo con el audio
ffmpeg -i video.mp4 -c:v copy -af "highpass=f=80,loudnorm=I=-16:TP=-1.5:LRA=11" -c:a aac -b:a 160k -ar 48000 video-voz-pareja.mp4
```
El tercero sube la voz si está baja, la deja pareja y saca el zumbido grave. 🔴 Siempre con `-ar 48000`:
`loudnorm` sube la frecuencia del audio muy por encima de lo normal y hay teléfonos y apps que
después no lo reproducen.

### Más rápido o en cámara lenta
```bash
ffmpeg -i video.mp4 -filter_complex "[0:v]setpts=0.5*PTS[v];[0:a]atempo=2.0[a]" -map "[v]" -map "[a]" CALIDAD video-x2.mp4
ffmpeg -i video.mp4 -vf "setpts=2.0*PTS" -an CALIDAD video-lento.mp4
```
`0.5` es el doble de rápido y `2.0` la mitad. La cámara lenta queda fluida solo si el video se grabó a
60 cuadros por segundo o más; a 30 se ve a saltos.

### Tu logo en una esquina
```bash
ffmpeg -i video.mp4 -i logo.png -filter_complex "[1:v]scale=iw*0.15:-1[l];[0:v][l]overlay=W-w-40:H-h-40" CALIDAD video-con-logo.mp4
```
El logo ocupa el 15 % del ancho, abajo a la derecha. Usá un PNG con fondo transparente. Para arriba a
la izquierda: `overlay=40:40`.

### Subtítulos
Primero el `.srt` con el skill `transcribir` (`--srt`). Después hay dos formas:

- **Como pista** (se activan en el reproductor; funciona con cualquier FFmpeg):
  ```bash
  ffmpeg -i video.mp4 -i video.srt -c:v copy -c:a copy -c:s mov_text -metadata:s:s:0 language=spa video-con-subs.mp4
  ```
- **Pegados a la imagen** (los que se ven en Instagram, que no lee pistas):
  ```bash
  ffmpeg -i video.mp4 -vf "subtitles=video.srt:force_style='FontName=Arial,FontSize=16,Outline=2,MarginV=60'" CALIDAD video-con-subs.mp4
  ```
  Necesita un FFmpeg con el filtro `subtitles`. Revisalo con `ffmpeg -filters | grep subtitles`. Si no
  aparece, decíselo al usuario y ofrecele la pista, o que use los subtítulos automáticos de Instagram.

## 4. Antes de decir «listo»

1. **Revisá el resultado** con el ffprobe del paso 2: que la duración, el tamaño y el audio sean los
   esperados.
2. **Mirá una foto** del medio del resultado (receta «Fotos») para confirmar que el encuadre, el logo o
   los subtítulos quedaron bien. Si podés ver imágenes, abrila vos.
3. **Contale al usuario** dónde quedó el archivo, cuánto pesa y cuánto dura.

## Cuidados

- No subas ni mandes el video a ningún lado sin que el usuario lo pida: todo pasa en su compu.
- Si el video tiene personas que no son el usuario o material de otros, recordale que para publicarlo
  necesita su permiso.
- Los videos ocupan mucho: borrá los archivos intermedios que creaste (no los del usuario) cuando
  termines, y avisá si el disco está por llenarse.
- En Windows (PowerShell) los comandos son los mismos; si una ruta tiene espacios, va entre comillas.
