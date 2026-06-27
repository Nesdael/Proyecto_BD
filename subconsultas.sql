-- Estudiantes cuya calificación promedio supera el promedio general
SELECT e.nombre_completo AS estudiante,
    ROUND(AVG(i.calificacion_final), 2) AS promedio_estudiante
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
GROUP BY e.nombre_completo
HAVING AVG(i.calificacion_final) > (
        SELECT AVG(calificacion_final) FROM inscripciones
)
ORDER BY promedio_estudiante DESC;

-- Carreras con estudiantes inscritos en cursos de semestre >= 2 (EXISTS)
SELECT DISTINCT e.carrera
FROM estudiantes e
WHERE EXISTS (
        SELECT 1
        FROM inscripciones i
        JOIN cursos c ON c.id_curso = i.id_curso
        WHERE i.id_estudiante = e.id_estudiante
            AND c.semestre >= 2
);

-- (alternativa con IN)
-- SELECT DISTINCT carrera
-- FROM estudiantes
-- WHERE id_estudiante IN (
--         SELECT i.id_estudiante
--         FROM inscripciones i
--         JOIN cursos c ON c.id_curso = i.id_curso
--         WHERE c.semestre >= 2
-- );

-- Indicadores generales con ROUND, SUM, MAX, MIN, COUNT
SELECT COUNT(*)                               AS total_inscripciones,
    ROUND(AVG(calificacion_final), 2)      AS promedio_general,
    MAX(calificacion_final)                AS nota_maxima,
    MIN(calificacion_final)                AS nota_minima,
    SUM(calificacion_final)                AS suma_notas
FROM inscripciones;