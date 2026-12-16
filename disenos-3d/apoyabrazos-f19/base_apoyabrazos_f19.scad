// =====================================================================
//  Base de apoyabrazos tipo F-19 (reemplazo imprimible)
//  Óvalo 125 x 80 mm, cuna con doble curvatura, base de 5 mm,
//  ceja perimetral para la almohadilla, anclaje central con avellanado
//  y costillas de refuerzo por debajo.
//  Todas las medidas en mm. Cambia los parámetros y vuelve a exportar.
// =====================================================================

/* [Contorno] */
largo        = 125;   // eje Y
ancho        = 80;    // eje X
grosor       = 5;     // grosor de la base (medido perpendicular a la superficie)

/* [Curvatura] */
flecha_ancho = 18;    // cuánto suben los bordes laterales respecto al centro (curva envolvente)
flecha_largo = 10;    // cuánto suben las puntas delantera/trasera (≈15° en el borde)

/* [Ceja perimetral (retiene la almohadilla)] */
ceja_alto    = 2;
ceja_ancho   = 3;

/* [Anclaje central] */
agujero_d    = 5.5;   // pasante para tornillo M5
avellanado_d = 11;    // cabeza de tornillo M5 cabeza botón (ISO 7380)
avellanado_h = 3;     // profundidad del alojamiento de la cabeza
boss_d       = 30;    // diámetro del apoyo plano inferior
boss_h       = 2;     // cuánto sobresale el apoyo por debajo de la base

/* [Costillas inferiores] */
costillas_n     = 5;
costilla_largo  = 52;
costilla_ancho  = 2;
costilla_alto   = 2;
costilla_paso   = 7;

/* [Resolución] */
nx = 40;   // divisiones de la malla en X
ny = 60;   // divisiones de la malla en Y
$fn = 72;

// ---------------------------------------------------------------------
a = flecha_ancho / pow(ancho/2, 2);   // z = a·x² + b·y²
b = flecha_largo / pow(largo/2, 2);

function sup(x, y)  = [x, y, a*x*x + b*y*y];
function nrm(x, y)  = let(v = [-2*a*x, -2*b*y, 1]) v / norm(v);
function pt(x, y, d) = sup(x, y) + d * nrm(x, y);

// Losa curva entre los desplazamientos d0 (abajo) y d1 (arriba) sobre la superficie
module losa(d0, d1, mx = 4) {
    X0 = -ancho/2 - mx;  X1 = ancho/2 + mx;
    Y0 = -largo/2 - mx;  Y1 = largo/2 + mx;
    xs = [for (i = [0:nx]) X0 + (X1 - X0) * i / nx];
    ys = [for (j = [0:ny]) Y0 + (Y1 - Y0) * j / ny];
    N  = (nx + 1) * (ny + 1);
    function id(i, j) = j * (nx + 1) + i;
    pts = concat(
        [for (j = [0:ny]) for (i = [0:nx]) pt(xs[i], ys[j], d1)],   // arriba
        [for (j = [0:ny]) for (i = [0:nx]) pt(xs[i], ys[j], d0)]    // abajo
    );
    caras = concat(
        [for (j = [0:ny-1]) for (i = [0:nx-1])
            [id(i,j), id(i,j+1), id(i+1,j+1), id(i+1,j)]],                 // arriba
        [for (j = [0:ny-1]) for (i = [0:nx-1])
            [N+id(i,j), N+id(i+1,j), N+id(i+1,j+1), N+id(i,j+1)]],         // abajo
        [for (i = [0:nx-1]) [id(i,0), id(i+1,0), N+id(i+1,0), N+id(i,0)]],         // y-
        [for (i = [0:nx-1]) [id(i+1,ny), id(i,ny), N+id(i,ny), N+id(i+1,ny)]],     // y+
        [for (j = [0:ny-1]) [id(0,j+1), id(0,j), N+id(0,j), N+id(0,j+1)]],         // x-
        [for (j = [0:ny-1]) [id(nx,j), id(nx,j+1), N+id(nx,j+1), N+id(nx,j)]]      // x+
    );
    polyhedron(points = pts, faces = caras, convexity = 6);
}

module ovalo(rx, ry, h = 200) {
    translate([0, 0, -h/2]) linear_extrude(h) scale([rx, ry]) circle(r = 1, $fn = 120);
}

module base() {
    difference() {
        union() {
            // Cuerpo principal
            intersection() { losa(-grosor, 0); ovalo(ancho/2, largo/2); }
            // Ceja perimetral
            intersection() {
                losa(-0.01, ceja_alto);
                difference() {
                    ovalo(ancho/2, largo/2);
                    ovalo(ancho/2 - ceja_ancho, largo/2 - ceja_ancho);
                }
            }
            // Costillas de refuerzo inferiores (siguen la curva)
            intersection() {
                losa(-grosor - costilla_alto, -grosor + 0.01);
                for (k = [0:costillas_n-1])
                    translate([0, (k - (costillas_n-1)/2) * costilla_paso, 0])
                        cube([costilla_largo, costilla_ancho, 200], center = true);
            }
            // Apoyo plano del anclaje
            translate([0, 0, -grosor - boss_h]) cylinder(d = boss_d, h = grosor + boss_h - 1);
        }
        // Agujero pasante
        cylinder(d = agujero_d, h = 100, center = true);
        // Alojamiento para la cabeza del tornillo (desde la cara de la almohadilla)
        translate([0, 0, -avellanado_h]) cylinder(d = avellanado_d, h = 50);
    }
}

base();
