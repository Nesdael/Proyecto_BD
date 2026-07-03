# StreamHub — Base de datos en MongoDB

Modelado y operaciones sobre una base de datos NoSQL para una plataforma de _streaming_ ficticia llamada **StreamHub**. Todo el trabajo vive en un único script (`script.js`) pensado para ejecutarse en MongoDB (Mongo Shell / `mongosh` o el playground de MongoDB for VS Code / Compass).

El script cubre el ciclo completo: creación de la base y colecciones, inserción de datos, consultas con distintos operadores, actualizaciones, eliminaciones, índices y agregaciones.

---

## Tecnología

- **MongoDB** (base de datos NoSQL orientada a documentos)
- **mongosh** o **MongoDB for VS Code / Compass** (para ejecutar el script)

---

## Modelo de datos

La base se llama `streamhub_db` y tiene tres colecciones:

### `usuarios`
Las personas registradas en la plataforma.

| Campo | Tipo | Descripción |
|---|---|---|
| `_id` | ObjectId | Identificador único |
| `nombre` | String | Nombre del usuario |
| `email` | String | Correo |
| `historial_vistos` | Number | Cantidad de contenidos que ha visto |
| `suscripcion` | String | Plan: `Premium`, `Estándar` o `Básica` |
| `generos_favoritos` | Array | Lista de géneros preferidos |

### `contenidos`
El catálogo. Junta películas y series en una misma colección, diferenciadas por el campo `tipo`.

| Campo | Tipo | Descripción |
|---|---|---|
| `_id` | ObjectId | Identificador único |
| `titulo` | String | Título del contenido |
| `tipo` | String | `Película` o `Serie` |
| `duracion_min` | Number | Duración en minutos |
| `generos` | Array | Lista de géneros del título |
| `anio` | Number | Año de estreno |
| `sinopsis` | String | Descripción corta |

### `valoraciones`
Conecta un usuario con un contenido y guarda la calificación. Es la colección "puente" (relación) entre las otras dos, usando los `ObjectId` como referencia.

| Campo | Tipo | Descripción |
|---|---|---|
| `usuario_id` | ObjectId | Referencia al usuario |
| `contenido_id` | ObjectId | Referencia al contenido |
| `calificacion` | Number | Nota de 1 a 5 |
| `comentario` | String | Comentario del usuario |

---

## Cómo ejecutarlo

**Opción 1 — mongosh (terminal):**
```bash
mongosh < script.js
```

> El script arranca con `use('streamhub_db')`. Si la base no existe, MongoDB la crea sola al insertar el primer dato.

---

## Qué hace el script (por secciones)

### 1. Creación de colecciones
Se crean `usuarios`, `contenidos` y `valoraciones` de forma explícita con `createCollection()`. En MongoDB no es obligatorio (nacen solas al insertar), pero deja el modelo claro.

### 2. Insertar datos
- `insertMany()` para cargar varios documentos de un solo golpe.
- `insertOne()` para agregar uno solo (así quedan demostrados los dos métodos).

### 3. Consultas
Lectura de datos con distintos operadores:

| Operador | Para qué | Ejemplo en el script |
|---|---|---|
| `$gt` | Mayor que | Películas de más de 120 min |
| `$lt` | Menor que | Contenido estrenado antes de 2015 |
| `$eq` | Igual a | Contenido del año 2021 exacto |
| `$in` | Que esté en una lista | Sci-Fi o Comedia |
| `$regex` (`$options: "i"`) | Buscar texto sin importar mayúsculas | Título que contenga "rick" |
| `$and` | Deben cumplirse todas | Película **y** menos de 130 min |
| `$or` | Basta con una | Suscripción Estándar **o** menos de 4 vistos |

### 4. Actualizar y eliminar
- `updateOne()` con `$set` → cambia la calificación y comentario de una valoración puntual.
- `updateMany()` con `$addToSet` → agrega el género "Terror" a todos los Premium sin duplicar si ya lo tenían.
- `deleteOne()` → saca un título del catálogo.
- `deleteMany()` → borra en lote las valoraciones de menos de 3 estrellas.

### 5. Índices
Para acelerar las búsquedas:
- Índice simple sobre `titulo` (es lo que más se busca).
- Índice **compuesto** sobre `contenido_id` (ascendente) y `calificacion` (descendente), pensado para traer las valoraciones de un contenido ordenadas de mejor a peor.
- `getIndexes()` para verificar qué índices quedaron creados.

### 6. Agregaciones (reportes / métricas)
Dos _pipelines_ de agregación:

**a) Promedio de calificación por contenido** (solo notas de 4 o más):
`$match` → `$group` (promedio + total de votos) → `$lookup` (cruza con `contenidos` para traer el título) → `$unwind` → `$project` → `$sort`.

**b) Cantidad de películas por género:**
`$match` (solo películas) → `$unwind` (abre el array `generos`) → `$group` (cuenta por género) → `$sort` → `$project`.

---

## Notas

- Los `ObjectId` están escritos con valores fijos en el script para que las referencias entre colecciones (`usuarios` ↔ `valoraciones` ↔ `contenidos`) coincidan siempre y las consultas sean reproducibles.
- Si se ejecuta el script varias veces sobre la misma base, conviene limpiar antes las colecciones (o hacer `db.dropDatabase()`), porque los `_id` fijos generarían un error de clave duplicada.
