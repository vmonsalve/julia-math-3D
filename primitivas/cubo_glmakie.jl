

using GLMakie
using GeometryBasics

# Un cubo se puede construir a partir de 8 vértices.
# Cada vértice representa una esquina en el espacio 3D.
vertices = Point3f[
    Point3f(-1, -1, -1),
    Point3f( 1, -1, -1),
    Point3f( 1,  1, -1),
    Point3f(-1,  1, -1),
    Point3f(-1, -1,  1),
    Point3f( 1, -1,  1),
    Point3f( 1,  1,  1),
    Point3f(-1,  1,  1)
]

# Las caras del cubo se construyen uniendo vértices.
# Aunque visualmente pensamos en 6 caras cuadradas,
# internamente usamos triángulos.
faces = TriangleFace{Int}[
    # Cara inferior
    TriangleFace((1, 2, 3)),
    TriangleFace((1, 3, 4)),

    # Cara superior
    TriangleFace((5, 7, 6)),
    TriangleFace((5, 8, 7)),

    # Cara frontal
    TriangleFace((1, 5, 6)),
    TriangleFace((1, 6, 2)),

    # Cara derecha
    TriangleFace((2, 6, 7)),
    TriangleFace((2, 7, 3)),

    # Cara trasera
    TriangleFace((3, 7, 8)),
    TriangleFace((3, 8, 4)),

    # Cara izquierda
    TriangleFace((4, 8, 5)),
    TriangleFace((4, 5, 1))
]

cubo = GeometryBasics.Mesh(vertices, faces)

fig = Figure(size = (900, 900))

ax = Axis3(
    fig[1, 1],
    aspect = :data,
    title = "Cubo generado con GLMakie"
)

mesh!(
    ax,
    cubo,
    color = :orange,
    shading = true
)

wireframe!(
    ax,
    cubo,
    color = :black,
    linewidth = 2
)

# Carpeta de salida
ruta_visualizaciones = joinpath(@__DIR__, "..", "visualizaciones")
mkpath(ruta_visualizaciones)

# Guardamos la imagen
ruta_salida = joinpath(ruta_visualizaciones, "cubo_glmakie.png")
save(ruta_salida, fig)

# Mostramos la ventana interactiva
screen = display(fig)
wait(screen)