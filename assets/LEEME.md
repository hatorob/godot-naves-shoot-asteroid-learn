# Assets – Juego de naves (Godot 4, 2D)

Pixel art. La **nave apunta hacia arriba**. Si tu nave gira con `rotation` (estilo asteroides, donde 0 = derecha), pon el `Sprite2D` con `rotation_degrees = 90` dentro del nodo de la nave, o usa `rotation = direccion.angle() + PI/2`.

| Carpeta | Contenido | Tamaño |
|---|---|---|
| nave/ | `nave.png` y `nave_fuego_3f.png` (fuego del motor, 3 cuadros en fila) | 32x32 / 32x12 por cuadro |
| laser/ | `laser_azul/rojo/verde.png` (vertical) e `impacto_azul/rojo_3f.png` | 7x20 / 16x16 por cuadro |
| asteroides/ | `asteroide_<tipo>_<tamaño>_<1|2>.png` · tipos: roca, hielo, metal, lava · tamaños: grande, mediano, pequeno | 64 / 32 / 16 |
| efectos/ | `explosion_6f.png` (6 cuadros en fila) | 48x48 por cuadro |
| fondo/ | `fondo_espacio_512.png` (se repite sin cortes) y `estrellas_parallax_512.png` (transparente) | 512x512 |

## Pasos en Godot 4
1. Copia la carpeta `assets` dentro de tu proyecto (por ejemplo `res://assets`).
2. **Para que no se vea borroso:** Project Settings → Rendering → Textures → Default Texture Filter = **Nearest**.
3. **Animaciones** (fuego, impacto, explosión): `AnimatedSprite2D` → SpriteFrames → "Add frames from sprite sheet" → Horizontal = número de cuadros (3 o 6), Vertical 1 → selecciona todos. Velocidad sugerida: fuego 12 FPS, explosión 12 FPS sin loop (al terminar, `queue_free()` con la señal `animation_finished`).
4. **Fondo que se mueve:** `Parallax2D` (Godot 4.3+) con un `Sprite2D` del fondo y `repeat_size = (512, 512)`; agrega otro `Parallax2D` con la capa de estrellas y un `scroll_scale` mayor para dar profundidad. Alternativa simple: `TextureRect` con Stretch Mode = Tile.
5. **Asteroides:** cuando un grande recibe un láser, crea 2 medianos; un mediano crea 2 pequeños; el pequeño explota. Para la colisión usa un `CollisionShape2D` circular con radio ≈ 28 / 14 / 7.
6. **Láser:** `Area2D` + `Sprite2D` + `CollisionShape2D` rectangular de 3x18. El rojo sirve para enemigos y el verde para un power-up.
