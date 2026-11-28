## Escena / Bloque
Bloque 0 — Consolidación de Identidad de Personaje (Character Sheet del Protagonista).
Objetivo: Fijar referencias faciales estáticas (frontal, 3/4 y perfil) antes de generar la Escena 2 para garantizar consistencia en futuros planos image-to-video.

## Prompts de Generación
- Assets generados por Director Creativo (Gemini Notebook) a partir del canon de `canon/bible.md` (`video_1.mp4`):
  - `assets/keyframes/char_protagonista_front.png` (ancla frontal neutra)
  - `assets/keyframes/char_protagonista_3quarter.png` (ángulo 3/4 contemplativo)
  - `assets/keyframes/char_protagonista_profile.png` (perfil derecho con luz de recorte cian/dorada)
- Estilo fijado: Ilustración digital pictórica de alta fantasía, piel curtida, cabello castaño ondulado hasta los hombros, barba completa, iluminación bioluminiscente cian y dorada sobre bosque nocturno.

## Parámetros Técnicos
- Registrar los 3 archivos de referencia en `assets/keyframes/` (rastreados vía Git LFS).
- Actualizar `docs/journal/INTER_AGENT_COMMS.md` marcando la identidad facial del protagonista como "BLOQUEADA / CANÓNICA".
- Confirmar commit y estado limpio para pasar al diseño de la Escena 2.
