-- Crear rol y otorgar permiso de solo lectura sobre la vista
CREATE ROLE revisor_academico;
GRANT SELECT ON vista_historial_academico TO revisor_academico;
 
-- Revocar permisos de modificación de datos en inscripciones
REVOKE INSERT, UPDATE, DELETE ON inscripciones FROM revisor_academico;
 
-- Simular actualización de calificaciones con manejo de transacción
BEGIN;
 
    -- Primera actualización (se conservará)
    UPDATE inscripciones
    SET calificacion_final = 5.0
    WHERE id_inscripcion = 1;
 
    SAVEPOINT antes_de_correccion;
 
    -- Segunda actualización (se descartará)
    UPDATE inscripciones
    SET calificacion_final = 0.0
    WHERE id_inscripcion = 2;
 
    -- Nos arrepentimos del segundo cambio: volvemos al SAVEPOINT
    ROLLBACK TO SAVEPOINT antes_de_correccion;
 
-- Confirmamos: solo queda la primera actualización
COMMIT;
 
-- Verificar el resultado de la transacción
SELECT id_inscripcion, calificacion_final
FROM inscripciones
WHERE id_inscripcion IN (1, 2);