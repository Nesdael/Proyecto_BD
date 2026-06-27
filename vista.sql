CREATE VIEW vista_historial_academico AS
SELECT e.nombre_completo AS estudiante,
       c.nombre          AS curso,
       d.nombre_completo AS docente,
       c.semestre,
       i.calificacion_final
FROM inscripciones i
JOIN estudiantes e ON e.id_estudiante = i.id_estudiante
JOIN cursos c      ON c.id_curso      = i.id_curso
LEFT JOIN docentes d ON d.id_docente  = c.id_docente;
 
-- Probar la vista
    SELECT * FROM vista_historial_academico
    ORDER BY estudiante;