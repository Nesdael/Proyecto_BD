# HU1M4 — Base de datos Hospital "Vida Sana"



Diseño de una base de datos relacional para gestionar **pacientes, médicos, citas y diagnósticos** de forma consistente y sin duplicidades. Incluye modelo conceptual (DER) y modelo relacional, normalizados hasta la **tercera forma normal (3FN)**.

> No incluye scripts SQL de creación, carga de datos ni interfaz gráfica.

## Entidades

| Entidad | Clave primaria | Atributos |
|---|---|---|
| **Medicos** | id_medico | nombre_medico, apellido_medico, email_medico, especialidad, numero_licencia |
| **Pacientes** | id_paciente | nombre_paciente, apellido_paciente, email_paciente, tipo_documento, documento, telefono_paciente |
| **Citas** | id_cita | id_medico (FK), id_paciente (FK), fecha, hora, lugar |
| **Diagnostico** | id_diagnostico | id_cita (FK, único), descripcion |

## Relaciones

| Relación | Entidades | Cardinalidad |
|---|---|---|
| tiene | Medicos → Citas | 1:N |
| Pide | Pacientes → Citas | 1:N |
| Genera | Citas → Diagnostico | 1:1 |

> La relación 1:1 entre **Citas** y **Diagnostico** se garantiza con la restricción `UNIQUE` sobre `id_cita` en la tabla `diagnostico`.

## Campos únicos

- pacientes: `email_paciente`, `documento`, `telefono_paciente`
- medicos: `email_medico`, `numero_licencia`
- diagnostico: `id_cita`

## Normalización

- **1FN:** todos los atributos son atómicos (sin grupos repetidos).
- **2FN:** las claves primarias son de una sola columna, por lo que no existen dependencias parciales.
- **3FN:** no hay dependencias transitivas; cada atributo no clave depende únicamente de su clave primaria.

## Archivos del proyecto

```
HU1M4/
├── DER.drawio.png                          # Modelo conceptual (Diagrama Entidad-Relación)
├── modeloDetalladoDeComponentesHU1M4.png   # Modelo detallado de componentes (apoyo)
├── modeloRelacionalHU1M4.png               # Modelo relacional con tipos de datos
└── README.md
```

## Notas

- Los identificadores de documento (`documento`) y licencia (`numero_licencia`) se modelan como `VARCHAR` y no como tipos numéricos, ya que pueden contener ceros a la izquierda, letras o valores fuera del rango de `INTEGER`, y no se usan en operaciones matemáticas.
- Herramientas usadas: draw.io (modelo conceptual) y dbdiagram.io (modelo relacional).

## Autor: 
Nestor D. Duran F.