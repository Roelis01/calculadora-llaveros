# Calculadora Llaveros 3D — PWA

Calcula el costo por unidad y el precio de venta de llaveros impresos en 3D
(material, energía, amortización, mantenimiento, mano de obra, post-proceso y envío),
con margen y descuento por volumen. Funciona sin conexión y se puede instalar en Android.

Funciones:
- Recalcula al escribir y recuerda los últimos valores usados.
- Modelos guardados (por ejemplo "Llavero chico", "Llavero con nombre") para cotizar rápido.
- Varias piezas por impresión: luz, desgaste, mantenimiento y trabajo se reparten entre ellas.
- Embalaje y envío por pedido, repartidos entre las piezas.
- Ganancia como recargo sobre el costo o como margen sobre el precio.
- Aviso si el descuento te deja vendiendo por debajo del costo.
- Total y ganancia del pedido.
- Cotización para el cliente: enviar por WhatsApp o copiar.
- Exportar CSV (se abre en Excel con acentos correctos).

Los datos se guardan solo en el navegador del dispositivo (localStorage).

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
