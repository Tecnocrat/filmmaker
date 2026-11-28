## Escena / Bloque
Escena 2 — Acercamiento extremo a rostro y reflejo del ordenador de cristal (`video_2.mp4`).
Objetivo: Consolidar la identidad facial del protagonista en movimiento mediante un dolly-in progresivo sobre el bosque nocturno estable hasta mostrar el reflejo de la interfaz cristalina en sus pupilas.

## Prompts de Generación
- **Referencias utilizadas:** Retratos canónicos del protagonista (`char_protagonista_front.png`, `char_protagonista_3quarter.png`, `char_protagonista_profile.png`).
- **Prompt ejecutado:** "A shot where the camera slowly moves closer to the man's face, with the stable forest background, until the camera is so close that the reflection of the crystal computer is visible in his pupils, video language Spanish"
- **Archivo crudo depositado:** `assets/raw/video_2.mp4`

## Parámetros Técnicos
1. Verificar presencia de `assets/raw/video_2.mp4` (y los 3 retratos de identidad en `assets/keyframes/` si están pendientes de registro).
2. Ejecutar `ffprobe` sobre `assets/raw/video_2.mp4` para registrar resolución, FPS y duración originales en la bitácora.
3. Normalizar al estándar oficial (`1280x720`, `24 fps`, `H.264`, audio `48 kHz`):
   `.\scripts\normalize_clip.ps1 -VideoPath "assets\raw\video_2.mp4"`
4. Extraer primer y último fotograma para futuras transiciones:
   `.\scripts\extract_frames.ps1 -VideoPath "assets\normalized\video_2_norm.mp4"`
5. Generar borrador concatenado (`video_1` + `video_2`) en `renders\preview_roughcut.mp4`:
   `.\scripts\concat_preview.ps1`
6. Actualizar `docs/journal/INTER_AGENT_COMMS.md` con los resultados de ingesta, hacer commit y `git push origin master`.
7. Devolver reporte estructurado (`[ESTADO]`, `[ASSETS]`, `[SIGUIENTE PASO]`) para el Director Creativo.
