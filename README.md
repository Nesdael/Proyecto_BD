# Gestión Académica Universidad

Base de datos relacional para la gestión académica de una universidad: estudiantes, docentes, cursos e inscripciones. El proyecto cubre desde el diseño del esquema hasta consultas avanzadas, vistas, control de acceso y transacciones.

Construido con **PostgreSQL**.

---

## Contenido

- [Modelo de datos](#modelo-de-datos)
- [Requisitos](#requisitos)
- [Cómo ejecutar](#cómo-ejecutar)
- [Estructura del script](#estructura-del-script)
- [Notas importantes](#notas-importantes)

---

## Modelo de datos

Cuatro tablas relacionadas:

| Tabla | Descripción | Llaves |
|-------|-------------|--------|
| `estudiantes` | Datos de los estudiantes | PK: `id_estudiante` |
| `docentes` | Datos de los docentes | PK: `id_docente` |
| `cursos` | Cursos ofertados, cada uno con un docente | PK: `id_curso`, FK: `id_docente` |
| `inscripciones` | Relación estudiante–curso con su calificación | PK: `id_inscripcion`, FK: `id_estudiante`, `id_curso` |

### Relaciones

- Un **docente** puede dictar muchos **cursos**. Si se elimina un docente, sus cursos quedan con `id_docente = NULL` (`ON DELETE SET NULL`), no se borran.
- Un **estudiante** puede inscribir muchos **cursos** y un **curso** puede tener muchos **estudiantes**: relación N:M resuelta con la tabla `inscripciones`.
- Si se elimina un estudiante o un curso, sus inscripciones se borran en cascada (`ON DELETE CASCADE`).

### Restricciones aplicadas

- **NOT NULL** en los campos obligatorios.
- **UNIQUE** en `identificacion`, `correo_electronico`, `correo_institucional` y `codigo`.
- **FOREIGN KEY** con políticas de borrado (`SET NULL` / `CASCADE`).
- **CHECK**:
  - `calificacion_final` entre 0.0 y 5.0
  - `anios_experiencia >= 0`
  - `creditos > 0`
  - `semestre` entre 1 y 10
  - formato básico de correo
  - `genero` limitado a Masculino / Femenino / Otro
  - `fecha_ingreso` posterior a `fecha_nacimiento`

---

## Requisitos

- PostgreSQL 13 o superior
- Un cliente para ejecutar SQL: `psql`, pgAdmin, DBeaver, etc.

---

## Cómo ejecutar

El script asume que la base de datos se crea primero y luego se trabaja dentro de ella.

### Opción A — desde `psql`

```bash
# 1. Crear la base de datos
psql -U postgres -c "CREATE DATABASE gestion_academica_universidad;"

# 2. Ejecutar el script dentro de la base recién creada
psql -U postgres -d gestion_academica_universidad -f gestion_academica_universidad.sql
```

### Opción B — desde pgAdmin

1. Crea la base de datos `gestion_academica_universidad` (clic derecho en *Databases → Create → Database*).
2. Abre el Query Tool **conectado a esa base**.
3. Pega el contenido del `.sql` (sin la línea de `CREATE DATABASE`, que ya hiciste en el paso 1) y ejecútalo.

> El `CREATE DATABASE` está comentado al inicio del script porque no puede ejecutarse dentro de la misma conexión que el resto de las sentencias.

---

## Estructura del script

El archivo `gestion_academica_universidad.sql` está dividido en seis bloques:

| Bloque | Contenido |
|--------|-----------|
| **Task 1** | Creación de la base y las cuatro tablas con todas sus restricciones. |
| **Task 2** | Inserción de datos: 10 docentes, 10 estudiantes, 10 cursos, 18 inscripciones. |
| **Task 3** | Consultas básicas: JOINs, `GROUP BY`, `HAVING`, `ALTER TABLE` y borrado de docente. |
| **Task 4** | Subconsultas (`EXISTS` / `IN`) y funciones de agregación (`ROUND`, `SUM`, `MAX`, `MIN`, `COUNT`). |
| **Task 5** | Vista `vista_historial_academico` (estudiante, curso, docente, semestre y calificación). |
| **Task 6** | Rol `revisor_academico`, permisos `GRANT`/`REVOKE` y transacción con `SAVEPOINT`, `ROLLBACK` y `COMMIT`. |

### Consultas destacadas (Task 3 y 4)

- Listado de estudiantes con sus cursos e inscripciones.
- Cursos dictados por docentes con más de 5 años de experiencia.
- Promedio de calificaciones por curso.
- Estudiantes inscritos en más de un curso.
- Cursos con más de 2 estudiantes inscritos.
- Estudiantes con promedio por encima del promedio general.
- Carreras con estudiantes en cursos de semestre ≥ 2.

---

## Notas importantes

- **El borrado del Task 3 es permanente.** El `DELETE FROM docentes WHERE id_docente = 10` elimina al docente para demostrar el `ON DELETE SET NULL`. Su curso queda con docente en `NULL`, no se borra. Es el comportamiento esperado.
- **Para correr todo limpio de nuevo**, lo más seguro es `DROP DATABASE gestion_academica_universidad;` y recrear, ya que el `ALTER TABLE ... ADD COLUMN` y el `CREATE ROLE` fallan si se ejecutan dos veces.
- **La vista usa `LEFT JOIN` con docentes** a propósito: así un curso sin docente (tras el borrado del Task 3) sigue apareciendo en el historial.
- **El rol `revisor_academico` no tiene login.** Es un rol de permisos. Para probarlo como usuario real habría que crearlo con `LOGIN` y contraseña, pero para el ejercicio basta demostrar `GRANT` y `REVOKE`.

---

## Escala de calificación

Las calificaciones usan la escala colombiana **0.0 a 5.0**, donde 3.0 suele ser la nota mínima aprobatoria.

## Autor
- Nestor D. Duran