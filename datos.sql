-- ---------- DOCENTES ----------
INSERT INTO docentes (nombre_completo, correo_institucional, departamento_academico, anios_experiencia) VALUES
('Carolina Restrepo Vélez', 'crestrepo@universidad.edu.co', 'Ingeniería de Sistemas', 12),
('Andrés Gómez Salazar',    'agomez@universidad.edu.co',    'Matemáticas',            8),
('María Fernanda Ríos',     'mfrios@universidad.edu.co',    'Ingeniería de Sistemas', 6),
('Julián Castro Mejía',     'jcastro@universidad.edu.co',   'Física',                 15),
('Diana Patricia López',    'dlopez@universidad.edu.co',    'Humanidades',            10),
('Sergio Ramírez Ortiz',    'sramirez@universidad.edu.co',  'Ingeniería de Sistemas', 4),
('Laura Beltrán Quintero',  'lbeltran@universidad.edu.co',  'Idiomas',                9),
('Camilo Andrés Torres',    'ctorres@universidad.edu.co',   'Matemáticas',            7),
('Natalia Suárez Pineda',   'nsuarez@universidad.edu.co',   'Ingeniería de Sistemas', 11),
('Felipe Morales Acosta',   'fmorales@universidad.edu.co',  'Administración',         5);
 
-- ---------- ESTUDIANTES ----------
INSERT INTO estudiantes (nombre_completo, correo_electronico, genero, identificacion, carrera, fecha_nacimiento, fecha_ingreso) VALUES
('Juan David Pérez Marín',  'jperez@estudiantes.edu.co',   'Masculino', '1045678901', 'Ingeniería de Sistemas', '2003-04-15', '2021-01-25'),
('Valentina Gómez Cano',    'vgomez@estudiantes.edu.co',   'Femenino',  '1045678902', 'Ingeniería de Sistemas', '2002-09-30', '2020-08-10'),
('Santiago Herrera Díaz',   'sherrera@estudiantes.edu.co', 'Masculino', '1045678903', 'Ingeniería Industrial',  '2004-01-12', '2022-01-24'),
('Mariana Ospina Ruiz',     'mospina@estudiantes.edu.co',  'Femenino',  '1045678904', 'Ingeniería de Sistemas', '2003-11-05', '2021-08-09'),
('Andrés Felipe Vargas',    'avargas@estudiantes.edu.co',  'Masculino', '1045678905', 'Administración',          '2001-06-20', '2019-08-12'),
('Sofía Martínez León',     'smartinez@estudiantes.edu.co','Femenino',  '1045678906', 'Ingeniería de Sistemas', '2003-02-28', '2021-01-25'),
('Daniel Restrepo Agudelo', 'drestrepo@estudiantes.edu.co','Masculino', '1045678907', 'Ingeniería Industrial',  '2002-12-14', '2020-08-10'),
('Laura Camila Jiménez',    'ljimenez@estudiantes.edu.co', 'Femenino',  '1045678908', 'Ingeniería de Sistemas', '2004-07-03', '2022-08-08'),
('Sebastián Mora Quiroz',   'smora@estudiantes.edu.co',    'Masculino', '1045678909', 'Administración',          '2003-05-18', '2021-08-09'),
('Isabella Cardona Ruiz',   'icardona@estudiantes.edu.co', 'Femenino',  '1045678910', 'Ingeniería de Sistemas', '2002-10-22', '2020-01-27');
 
-- ---------- CURSOS ----------
INSERT INTO cursos (nombre, codigo, creditos, semestre, id_docente) VALUES
('Programación I',         'SIS101', 4, 1, 1),
('Cálculo Diferencial',    'MAT101', 4, 1, 2),
('Estructuras de Datos',   'SIS201', 4, 3, 3),
('Física Mecánica',        'FIS101', 3, 2, 4),
('Comunicación Escrita',   'HUM101', 2, 1, 5),
('Bases de Datos',         'SIS301', 4, 4, 6),
('Inglés Técnico',         'IDI201', 2, 3, 7),
('Álgebra Lineal',         'MAT201', 3, 2, 8),
('Ingeniería de Software', 'SIS401', 4, 5, 9),
('Fundamentos de Gestión', 'ADM101', 3, 1, 10);
 
-- ---------- INSCRIPCIONES ----------
INSERT INTO inscripciones (id_estudiante, id_curso, fecha_inscripcion, calificacion_final) VALUES
(1, 1, '2024-01-22', 4.5),
(1, 3, '2024-07-29', 3.8),
(1, 6, '2025-01-20', 4.2),
(2, 1, '2024-01-22', 4.9),
(2, 3, '2024-07-29', 4.7),
(2, 9, '2025-01-20', 4.6),
(3, 2, '2024-01-22', 3.2),
(3, 4, '2024-07-29', 2.8),
(4, 1, '2024-01-22', 4.0),
(4, 6, '2025-01-20', 4.4),
(5,10, '2023-08-14', 3.5),
(6, 1, '2024-01-22', 4.6),
(6, 3, '2024-07-29', 4.3),
(7, 2, '2024-01-22', 2.5),
(8, 1, '2024-08-05', 3.7),
(9,10, '2024-01-22', 4.4),
(10,3, '2023-07-31', 4.9),
(10,6, '2024-01-22', 4.7);