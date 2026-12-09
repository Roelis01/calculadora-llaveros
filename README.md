# Calculadora Llaveros 3D — PWA

Calcula el costo por unidad y el precio de venta de llaveros impresos en 3D
(material, energía, amortización, mantenimiento, mano de obra, post-proceso y envío),
con margen y descuento por volumen. Funciona sin conexión y se puede instalar en Android.

Archivos:
- `index.html` — la aplicación
- `manifest.json` — datos para instalarla como app
- `sw.js` — service worker (modo sin conexión)
- `icons/` — icono en SVG y PNG (192 y 512 px)
- `Calculadora_Llaveros_PWA.zip` — los mismos archivos en un paquete

Publicar gratis con GitHub Pages:
1. En el repositorio, ve a `Settings -> Pages`.
2. Selecciona la rama `main` y la carpeta `/ (root)`.
3. Espera ~1 minuto y abre `https://<tu-usuario>.github.io/calculadora-llaveros/`.
4. En Android Chrome: menú -> `Agregar a pantalla de inicio` (o el botón "Instalar app").

Notas:
- El service worker solo funciona bajo HTTPS (GitHub Pages lo hace).
- PWABuilder puede convertir esa URL en un APK si quieres instalar un archivo .apk.
- Si cambias archivos, sube el número de `CACHE_NAME` en `sw.js` para que los celulares descarguen la versión nueva.
