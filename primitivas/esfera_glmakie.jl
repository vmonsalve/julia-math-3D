using GLMakie

# Radio
r = 1.5

# Resolución
theta = range(0, π, length=100)
phi = range(0, 2π, length=100)

# Coordenadas paramétricas
x = [r * sin(t) * cos(p) for t in theta, p in phi]
y = [r * sin(t) * sin(p) for t in theta, p in phi]
z = [r * cos(t) for t in theta, p in phi]

# Figura
fig = Figure(size=(900, 900))

ax = Axis3(
    fig[1,1],
    aspect = :data
)

surface!(
    ax,
    x,
    y,
    z,

    colormap = :plasma
)

# Guardar
save("visualizaciones/esfera_glmakie.png", fig)

# Mostrar ventana
screen = display(fig)
wait(screen)