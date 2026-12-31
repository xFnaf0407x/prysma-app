# Prysma — Anatomía Interactiva

Aplicación web y móvil (Android / Capacitor) de aprendizaje adaptativo de anatomía humana, conectada en tiempo real con **Supabase** y desplegada en **Vercel**.

## Características principales

- **Banco de 2,160 preguntas ilustradas:** 27 categorías anatómicas y clínicas con 10 niveles de dificultad.
- **Algoritmo adaptativo:** Repetición espaciada (`+1` y `+3` lecciones), ponderación `3x` en áreas débiles (`<60%`) y retos dinámicos tras rachas rápidas.
- **Modos de práctica:** Ruta principal, Modo contrarreloj (60s) y Lección Flash semanal con progresión de niveles.
- **Gamificación y red de estudio:** Sistema de vidas recargables, rachas diarias, línea de tiempo de Conocimientos, 8 logros con 24 medallas, perfiles públicos, amigos y seguidores.
- **Multilenguaje:** Interfaz en 9 idiomas (`ES`, `EN`, `PT`, `ZH`, `FR`, `JA`, `DE`, `RU`, `IT`) con traducción automática en caché de preguntas y opciones.

## Estructura del proyecto

- `www/index.html` — Cliente SPA de Prysma.
- `supabase/migrations/` — Esquema, permisos, políticas RLS, funciones RPC y políticas de Storage en Supabase.
- `capacitor.config.json` — Configuración híbrida Android (Capacitor 6).
- `.github/workflows/build-apk.yml` — Compilación automatizada del APK en GitHub Actions.
- `vercel.json` — Configuración de despliegue estático y cabeceras de seguridad en Vercel.
