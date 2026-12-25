# Calculadora de impresión 3D — PWA

Precio por pieza a partir de los datos de tu laminador, con material, luz, desgaste,
mano de obra, riesgo de fallo, comisión y envío. Funciona sin conexión y se puede
instalar como app en Android.

Funciones:
- Precio en vivo con desglose apilado por capas (material, hardware, envío, mano de obra, luz y desgaste, fallo, comisión, ganancia).
- Perfiles de impresora (Ender 3 V3 SE, Bambu Lab A1 Combo, Creator 5) y comparación de la misma placa en cada una.
- La mano de obra se cobra tal cual: el porcentaje de ganancia no se le aplica.
- Comisión de plataforma, cargo fijo por venta y redondeo de precio.
- Pedido: piezas del pedido, empaque y envío por pedido (repartido entre las piezas), descuento por volumen.
- Aviso cuando el descuento deja el precio por debajo del costo.
- Total del pedido, placas necesarias y tiempo de impresión.
- Cotización para el cliente por WhatsApp o copiada, con vista previa: negocio, cliente, anticipo, fecha de entrega y vigencia (todo opcional).
- Desglose interno copiado.
- Cotizaciones guardadas y cálculo para recuperar la inversión en la impresora.

Tus datos se guardan solo en el navegador del dispositivo (localStorage).

Archivos:
- `index.html` — la aplicación
- `manifest.json`, `sw.js` — instalación y modo sin conexión
- `icons/` — iconos de la app
- `fonts/` — tipografía Barlow (SIL Open Font License, ver `fonts/OFL.txt`)
- `Calculadora_Llaveros_PWA.zip` — los mismos archivos en un paquete

Publicar con GitHub Pages:
1. En el repositorio, `Settings -> Pages`: rama `main`, carpeta `/ (root)`.
2. Abre `https://<tu-usuario>.github.io/calculadora-llaveros/`.
3. En Android Chrome: botón "Instalar app" o menú -> `Instalar app` / `Agregar a pantalla de inicio`.

Si cambias archivos, sube el número de `CACHE_NAME` en `sw.js` para que los teléfonos descarguen la versión nueva.
