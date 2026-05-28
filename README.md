# Figuras geometricas 3D.

Repositorio con figuras geometricas 3D.

## Stack

- Julia v1.12.6
- GLMakie v0.13.10


## Figuras

- Nombre: Toroide
- Idea: generar una superficie tridimensional mediante ecuaciones paramétricas.

```math
\begin{aligned}
x &= (R + r\cos(v))\cos(u) \\
y &= (R + r\cos(v))\sin(u) \\
z &= r\sin(v)
\end{aligned}
```

Donde:

- `R` representa el radio mayor del toroide
- `r` representa el radio menor
- `u` y `v` son ángulos que recorren la superficie

### Qué está pasando

El toroide se construye usando una superficie paramétrica.

Primero imaginamos un círculo pequeño:

```math
r\cos(v),\ r\sin(v)
```

Luego ese círculo gira alrededor de un eje central.

El ángulo `u` controla la rotación completa alrededor del centro:

```math
\cos(u),\ \sin(u)
```

Matemáticamente:

- `cos` y `sin` generan movimiento circular
- `R` desplaza el círculo lejos del centro
- `r` controla el grosor del toroide

La combinación de ambas rotaciones genera la geometría toroidal.

### Operaciones matemáticas involucradas

El sistema utiliza:

- trigonometría
- coordenadas paramétricas
- superficies 3D
- rotación en torno a un eje

Las funciones trigonométricas:

```math
\cos(\theta),\ \sin(\theta)
```

permiten transformar ángulos en coordenadas circulares.

Esto hace posible construir superficies curvas complejas a partir de reglas matemáticas simples.

**Resultado Plot**

![Toroide Plot](visualizaciones/toroide_animado.gif "Toroide generado con Plot")

**Resultado GLMakie**

![Toroide GLMakie](visualizaciones/toroide_glmakie.png "Toroide generado con GLMakie")

---


---
- Nombre: Esfera
- Idea: generar una superficie tridimensional esférica usando coordenadas paramétricas.

```math
\begin{aligned}
x &= r\sin(\theta)\cos(\phi) \\
y &= r\sin(\theta)\sin(\phi) \\
z &= r\cos(\theta)
\end{aligned}
```

Donde:

- `r` representa el radio de la esfera
- `\theta` controla el movimiento vertical
- `\phi` controla la rotación alrededor de la esfera

### Qué está pasando

La esfera se construye usando trigonometría y rotación.

Primero imaginamos un círculo:

```math
\sin(\theta),\ \cos(\theta)
```

Luego ese círculo rota alrededor de un eje.

Las funciones:

```math
\cos(\phi),\ \sin(\phi)
```

permiten recorrer toda la superficie esférica.

Matemáticamente:

- `sin` y `cos` generan movimiento circular
- `\theta` mueve los puntos desde el polo superior al inferior
- `\phi` rota alrededor del eje central

La combinación de ambos ángulos genera la superficie completa.

### Operaciones matemáticas involucradas

El sistema utiliza:

- trigonometría
- coordenadas paramétricas
- superficies 3D
- rotación espacial

Las funciones trigonométricas:

```math
\cos(\theta),\ \sin(\theta)
```

transforman ángulos en posiciones dentro del espacio tridimensional.

Esto permite construir una esfera a partir de reglas matemáticas simples.

### Observaciones interesantes

Al acercar mucho la cámara aparecieron pequeños artefactos visuales cerca de los polos.

Esto ocurre porque la esfera renderizada no es una esfera matemática perfecta, sino una aproximación construida mediante polígonos y mallas 3D.

La geometría continua termina convirtiéndose en:

- vértices
- aristas
- triángulos
- superficies interpoladas

Esto permitió observar cómo funcionan internamente las mallas utilizadas en gráficos computacionales.

**Resultado GLMakie**

![Esfera GLMakie](visualizaciones/esfera_glmakie.png "Esfera generada con GLMakie")

---

- Nombre: Cubo
- Idea: construir una figura tridimensional utilizando vértices y triángulos.

### Qué está pasando

A diferencia de la esfera o el toroide, el cubo no necesita trigonometría para existir.

El cubo se construye definiendo posiciones exactas dentro del espacio 3D.

Primero se crean 8 vértices:

```text
(-1, -1, -1)
( 1, -1, -1)
( 1,  1, -1)
(-1,  1, -1)
(-1, -1,  1)
( 1, -1,  1)
( 1,  1,  1)
(-1,  1,  1)
```

Cada punto representa una esquina del cubo.

Luego esos puntos se unen mediante caras triangulares.

Aunque visualmente pensamos en un cubo como 6 cuadrados, internamente las GPUs trabajan usando triángulos.

Por eso cada cara cuadrada del cubo se divide en:

```text
2 triángulos
```

### Operaciones matemáticas involucradas

El sistema utiliza:

- coordenadas 3D
- vértices
- triangulación
- geometría espacial
- mallas poligonales

Las caras del cubo se construyen conectando índices de vértices:

```text
TriangleFace((1, 2, 3))
```

Esto significa:

- unir el vértice 1
- unir el vértice 2
- unir el vértice 3

para formar un triángulo.

La combinación de múltiples triángulos genera la superficie completa del cubo.

### Observaciones interesantes

Al activar el wireframe se hizo visible la triangulación interna del cubo.

Esto permitió observar que:

- las GPUs renderizan figuras usando triángulos
- las superficies aparentemente lisas son mallas poligonales
- incluso las caras cuadradas terminan divididas internamente

La representación 3D termina siendo una combinación de:

- vértices
- aristas
- triángulos
- interpolación visual

Esto conecta directamente con cómo funcionan los videojuegos y motores gráficos modernos.

**Resultado GLMakie**

![Cubo GLMakie](visualizaciones/cubo_glmakie.png "Cubo generado con GLMakie")


- Nombre: Cilindro
- Idea: construir una figura tridimensional con bases circulares y superficie lateral recta.

```math
\begin{aligned}
x &= r\cos(\theta) \\
y &= r\sin(\theta) \\
z &\in [-h/2, h/2]
\end{aligned}
```

Donde:

- `r` es el radio del cilindro
- `h` es la altura
- `\theta` recorre el círculo base de 0 a $2\pi$

### Qué está pasando

El cilindro se construye así:

1. Se generan puntos en dos círculos paralelos (base inferior y superior).
2. Cada círculo se aproxima con varios vértices distribuidos uniformemente.
3. Las bases se rellenan uniendo cada punto con el centro, formando triángulos isósceles.
4. La superficie lateral se forma uniendo los puntos de ambos círculos con pares de triángulos, creando "rectángulos" triangulados.

Visualmente, las bases parecen círculos, pero internamente son polígonos regulares y los triángulos convergen en el centro, generando el patrón de estrella.

### Operaciones matemáticas involucradas

El sistema utiliza:

- trigonometría para calcular los puntos de los círculos
- coordenadas polares
- mallas triangulares
- interpolación espacial

Las funciones trigonométricas:

```math
\cos(\theta),\ \sin(\theta)
```

permiten distribuir los vértices en las bases circulares.

La superficie lateral se genera conectando los puntos correspondientes de ambos círculos.

### Observaciones interesantes

Al igual que en otras figuras, las bases circulares no son perfectamente lisas, sino aproximadas por triángulos isósceles. Esto produce un patrón visible en el centro si el número de segmentos es bajo.

**Resultado GLMakie**

![Cilindro GLMakie](visualizaciones/cilindro_glmakie.png "Cilindro generado con GLMakie")


