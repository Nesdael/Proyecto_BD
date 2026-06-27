-- ---------- TABLA: estudiantes ----------
CREATE TABLE estudiantes (
    id_estudiante      SERIAL PRIMARY KEY,
    nombre_completo    VARCHAR(80)  NOT NULL,
    correo_electronico VARCHAR(80)  NOT NULL UNIQUE,
    genero             VARCHAR(20),
    identificacion     VARCHAR(20)  NOT NULL UNIQUE,
    carrera            VARCHAR(80)  NOT NULL,
    fecha_nacimiento   DATE         NOT NULL,
    fecha_ingreso      DATE         NOT NULL,
    CONSTRAINT chk_est_correo  CHECK (correo_electronico LIKE '%_@_%._%'),
    CONSTRAINT chk_est_genero  CHECK (genero IN ('Masculino','Femenino','Otro')),
    CONSTRAINT chk_est_fechas  CHECK (fecha_ingreso > fecha_nacimiento)
);
 
-- ---------- TABLA: docentes ----------
CREATE TABLE docentes (
    id_docente            SERIAL PRIMARY KEY,
    nombre_completo       VARCHAR(80)  NOT NULL,
    correo_institucional  VARCHAR(80)  NOT NULL UNIQUE,
    departamento_academico VARCHAR(80) NOT NULL,
    anios_experiencia     INTEGER      NOT NULL,
    CONSTRAINT chk_doc_correo      CHECK (correo_institucional LIKE '%_@_%._%'),
    CONSTRAINT chk_doc_experiencia CHECK (anios_experiencia >= 0)
);
 
-- ---------- TABLA: cursos ----------
CREATE TABLE cursos (
    id_curso   SERIAL PRIMARY KEY,
    nombre     VARCHAR(80) NOT NULL,
    codigo     VARCHAR(20) UNIQUE,
    creditos   INTEGER     NOT NULL,
    semestre   INTEGER     NOT NULL,
    id_docente INTEGER,
    CONSTRAINT fk_curso_docente FOREIGN KEY (id_docente)
        REFERENCES docentes(id_docente) ON DELETE SET NULL,
    CONSTRAINT chk_cur_creditos CHECK (creditos > 0),
    CONSTRAINT chk_cur_semestre CHECK (semestre BETWEEN 1 AND 10)
);
 
-- ---------- TABLA: inscripciones ----------
CREATE TABLE inscripciones (
    id_inscripcion     SERIAL PRIMARY KEY,
    id_estudiante      INTEGER NOT NULL,
    id_curso           INTEGER NOT NULL,
    fecha_inscripcion  DATE    DEFAULT CURRENT_DATE,
    calificacion_final DECIMAL(3,1) NOT NULL,
    CONSTRAINT fk_inscripcion_estudiante FOREIGN KEY (id_estudiante)
        REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE,
    CONSTRAINT fk_inscripcion_curso FOREIGN KEY (id_curso)
        REFERENCES cursos(id_curso) ON DELETE CASCADE,
    CONSTRAINT chk_ins_calificacion CHECK (calificacion_final BETWEEN 0.0 AND 5.0)
);