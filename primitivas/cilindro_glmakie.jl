using GLMakie
using GeometryBasics

# Parámetros del cilindro
radio = 1.0
altura = 2.0
n_segmentos = 40  # Más segmentos = más suave

# Vértices
vertices = Point3f[]

# Círculo inferior (z = -altura/2)
for i in 0:n_segmentos-1
    θ = 2π * i / n_segmentos
    push!(vertices, Point3f(radio * cos(θ), radio * sin(θ), -altura/2))
end
# Círculo superior (z = +altura/2)
for i in 0:n_segmentos-1
    θ = 2π * i / n_segmentos
    push!(vertices, Point3f(radio * cos(θ), radio * sin(θ), altura/2))
end
# Centro inferior y superior
push!(vertices, Point3f(0, 0, -altura/2)) # centro inf
push!(vertices, Point3f(0, 0, altura/2))  # centro sup

# Caras
faces = TriangleFace{Int}[]
# Laterales
for i in 1:n_segmentos
    a = i
    b = (i % n_segmentos) + 1
    c = a + n_segmentos
    d = b + n_segmentos
    push!(faces, TriangleFace((a, b, d)))
    push!(faces, TriangleFace((a, d, c)))
end
# Base inferior
centro_inf = 2*n_segmentos + 1
for i in 1:n_segmentos
    a = i
    b = (i % n_segmentos) + 1
    push!(faces, TriangleFace((centro_inf, b, a)))
end
# Base superior
centro_sup = 2*n_segmentos + 2
for i in 1:n_segmentos
    a = i + n_segmentos
    b = ((i % n_segmentos) + 1) + n_segmentos
    push!(faces, TriangleFace((centro_sup, a, b)))
end

cilindro = GeometryBasics.Mesh(vertices, faces)

fig = Figure(size = (900, 900))
ax = Axis3(fig[1, 1], aspect = :data, title = "Cilindro generado con GLMakie")

mesh!(ax, cilindro, color = :dodgerblue, shading = true)
wireframe!(ax, cilindro, color = :black, linewidth = 2)

# Carpeta de salida
ruta_visualizaciones = joinpath(@__DIR__, "..", "visualizaciones")
mkpath(ruta_visualizaciones)

# Guardamos la imagen
ruta_salida = joinpath(ruta_visualizaciones, "cilindro_glmakie.png")
save(ruta_salida, fig)

# Mostramos la ventana interactiva
screen = display(fig)
wait(screen)
