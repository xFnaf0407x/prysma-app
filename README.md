# Prysma — APK + GitHub + Vercel + Supabase (100% desde el teléfono)

## 1. Sube estos archivos a GitHub
- Crea un repositorio nuevo en GitHub (ej. `prysma-app`).
- Sube el contenido de esta carpeta manteniendo la estructura:
  - `www/index.html`
  - `package.json`
  - `capacitor.config.json`
  - `vercel.json`
  - `.github/workflows/build-apk.yml`

## 2. Conecta el repositorio a Vercel
- Entra a `vercel.com` con tu cuenta de GitHub.
- Pulsa **Add New > Project** y selecciona `prysma-app`.
- Vercel detecta `vercel.json` y publica `www/index.html` en segundos.
- Copia la URL que te da (ejemplo: `https://prysma-app.vercel.app`).

## 3. Pega tus URLs y claves desde el teléfono
1. En GitHub, edita `capacitor.config.json` y reemplaza `https://TU-APP.vercel.app` por tu URL real de Vercel.
2. En GitHub, edita `www/index.html` (al final del archivo) y reemplaza:
   - `PEGA_AQUI_TU_SUPABASE_URL`
   - `PEGA_AQUI_TU_SUPABASE_ANON_KEY`

## 4. Descarga tu APK compilado en la nube
- Al guardar `capacitor.config.json` en `main`, **GitHub Actions** compila el APK solo (tarda ~2–4 minutos).
- Ve a la pestaña **Actions** en GitHub → abre la ejecución **Build Android APK** → baja hasta **Artifacts** → descarga `prysma-debug-apk` (descomprímelo e instala `app-debug.apk`).

## 5. Actualizaciones en tiempo real sin recompilar
- Cada vez que edites `www/index.html` en GitHub y guardes, **Vercel** actualiza la web en segundos y tu APK instalado en el teléfono se actualiza al abrirlo.
- Cada vez que edites `anatomy_questions` en **Supabase** (con Realtime activado), los datos llegan en vivo a la app.
