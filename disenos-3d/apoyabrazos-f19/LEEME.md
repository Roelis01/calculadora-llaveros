# Base de apoyabrazos F-19 (reemplazo imprimible)

Base ovalada de **125 × 80 mm** con curvatura envolvente, hecha a partir de las medidas de la pieza original.

| Archivo | Para qué |
|---|---|
| `base_apoyabrazos_f19.stl` | Listo para el slicer |
| `base_apoyabrazos_f19.scad` | Modelo paramétrico (OpenSCAD): cambia medidas y vuelve a exportar |
| `vista_previa.png` | Vistas: superior, inferior, frente y lado |

## Medidas del modelo
- Contorno: 125 mm de largo × 80 mm de ancho
- Grosor de la base: 5 mm (perpendicular a la curva)
- Curvatura: los bordes laterales suben 18 mm y las puntas 10 mm (≈15° en el borde)
- Ceja perimetral de 2 × 3 mm en la cara del velcro para sujetar la almohadilla
- Anclaje central: agujero de 5.5 mm (M5) con alojamiento de 11 × 3 mm para tornillo cabeza botón; apoyo plano de 30 mm por debajo
- 5 costillas de refuerzo por debajo, como en la original
- Altura total de la pieza: 27.7 mm · volumen ≈ 47.5 cm³ (≈ 59 g sólida)

## Mide antes de imprimir
1. **Tornillo del anclaje.** Si tu tornillo es M6, usa `agujero_d = 6.5`; ajusta `avellanado_d` a la cabeza.
2. **Profundidad de la curva.** Pon la original sobre la mesa con la cara cóncava hacia arriba y mide cuánto suben los bordes laterales (`flecha_ancho`) y las puntas (`flecha_largo`).
3. **Apoyo inferior.** Ajusta `boss_d` / `boss_h` al soporte de tu acople.

## Impresión recomendada
- Material: **PETG** o **ASA** (aguantan sol y sudor). PLA se deforma en el carro al sol.
- Orientación: cara cóncava hacia arriba y el apoyo plano sobre la cama.
- Soportes: **árbol (tree)**, solo desde la cama. Las paredes laterales llegan a unos 42°.
- Capa de 0.2 mm, 4 perímetros, relleno de 30 a 40 % gyroid.
- Pega los velcros en la cara cóncava (dos tiras de unos 60 × 20 mm) y luego la almohadilla de 10 mm.

> La pieza no lleva logotipos de marca.
