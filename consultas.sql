-- Listar todos los estudiantes con sus inscripciones y cursos (JOIN)
SELECT e.nombre_completo AS estudiante,
    c.nombre          AS curso,
    i.calificacion_final
FROM estudiantes e
JOIN inscripciones i ON e.id_estudiante = i.id_estudiante
JOIN cursos c        ON c.id_curso      = i.id_curso
ORDER BY e.nombre_completo;

-- Cursos dictados por docentes con más de 5 años de experiencia
SELECT c.nombre AS curso,
    d.nombre_completo AS docente,
    d.anios_experiencia
FROM cursos c
JOIN docentes d ON d.id_docente = c.id_docente
WHERE d.anios_experiencia > 5
ORDER BY d.anios_experiencia DESC;

-- Promedio de calificaciones por curso (GROUP BY + AVG)
SELECT c.nombre AS curso,
    ROUND(AVG(i.calificacion_final), 2) AS promedio
FROM cursos c
JOIN inscripciones i ON i.id_curso = c.id_curso
GROUP BY c.nombre
ORDER BY promedio DESC;

--  Estudiantes inscritos en más de un curso (HAVING COUNT(*) > 1)
SELECT e.nombre_completo AS estudiante,
    COUNT(*) AS total_cursos
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
GROUP BY e.nombre_completo
HAVING COUNT(*) > 1
ORDER BY total_cursos DESC;

--  ALTER TABLE: agregar columna estado_academico a estudiantes
ALTER TABLE estudiantes
ADD COLUMN estado_academico VARCHAR(20) DEFAULT 'Activo';

-- Eliminar un docente y observar el efecto en cursos (ON DELETE SET NULL)
-- Antes del DELETE: el docente 10 dicta 'Fundamentos de Gestión' (ADM101)
SELECT id_curso, nombre, id_docente FROM cursos WHERE id_docente = 10;

DELETE FROM docentes WHERE id_docente = 10;

--      Después del DELETE: id_docente del curso queda en NULL (no se borra el curso)
    SELECT id_curso, nombre, id_docente FROM cursos WHERE codigo = 'ADM101';

-- Cursos con más de 2 estudiantes inscritos (GROUP BY + COUNT + HAVING)
SELECT c.nombre AS curso,
    COUNT(i.id_estudiante) AS total_estudiantes
FROM cursos c
JOIN inscripciones i ON i.id_curso = c.id_curso
GROUP BY c.nombre
HAVING COUNT(i.id_estudiante) > 2
ORDER BY total_estudiantes DESC;
