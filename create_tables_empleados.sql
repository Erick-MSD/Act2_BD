USE empleados;

-- 🔥 Primero eliminamos si ya existen
DROP TABLE IF EXISTS asistencias;
DROP TABLE IF EXISTS vacaciones;
DROP TABLE IF EXISTS empleado_capacitaciones;
DROP TABLE IF EXISTS capacitaciones;
DROP TABLE IF EXISTS evaluaciones;
DROP TABLE IF EXISTS nomina;
DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS departamentos;
DROP TABLE IF EXISTS puestos;

-- 📌 Tablas principales
CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    numero_empleado VARCHAR(20) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido_paterno VARCHAR(50) NOT NULL,
    apellido_materno VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    genero ENUM('M','F','O') NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    estatus ENUM('activo','inactivo') NOT NULL,
    id_departamento INT NOT NULL,
    id_puesto INT NOT NULL,
    salario_base DECIMAL(10,2) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE departamentos (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL,
    descripcion TEXT NOT NULL,
    presupuesto DECIMAL(12,2) NOT NULL,
    ubicacion VARCHAR(150) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE puestos (
    id_puesto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_puesto VARCHAR(100) NOT NULL,
    descripcion TEXT NOT NULL,
    salario_minimo DECIMAL(10,2) NOT NULL,
    salario_maximo DECIMAL(10,2) NOT NULL,
    nivel VARCHAR(50) NOT NULL,
    area_funcional VARCHAR(100) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE nomina (
    id_nomina INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    periodo_ano YEAR NOT NULL,
    periodo_mes TINYINT UNSIGNED NOT NULL CHECK (periodo_mes BETWEEN 1 AND 12),
    salario_base DECIMAL(10,2) NOT NULL,
    horas_extra INT NOT NULL,
    bonos DECIMAL(10,2) NOT NULL,
    comisiones DECIMAL(10,2) NOT NULL,
    deducciones_fiscales DECIMAL(10,2) NOT NULL,
    salario_neto DECIMAL(10,2) NOT NULL,
    fecha_pago DATE NOT NULL,
    estatus_pago ENUM('pendiente','pagado') NOT NULL
);

CREATE TABLE evaluaciones (
    id_evaluacion INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    fecha_evaluacion DATE NOT NULL,
    periodo_ano YEAR NOT NULL,
    puntuacion_total DECIMAL(5,2) NOT NULL,
    comentarios TEXT,
    objetivos_cumplidos TEXT,
    areas_mejora TEXT,
    recomendaciones TEXT
);

CREATE TABLE capacitaciones (
    id_capacitacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_curso VARCHAR(150) NOT NULL,
    descripcion TEXT NOT NULL,
    proveedor VARCHAR(100) NOT NULL,
    duracion_horas INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    modalidad ENUM('online','presencial','mixta') NOT NULL,
    estatus ENUM('pendiente','en_progreso','finalizado') NOT NULL
);

CREATE TABLE empleado_capacitaciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    id_capacitacion INT NOT NULL,
    fecha_inscripcion DATE NOT NULL,
    estatus_participacion ENUM('inscrito','en_curso','completado') NOT NULL,
    calificacion DECIMAL(5,2)
);

CREATE TABLE vacaciones (
    id_vacacion INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    dias_solicitados INT NOT NULL,
    motivo TEXT,
    estatus ENUM('pendiente','aprobado','rechazado') NOT NULL
);

CREATE TABLE asistencias (
    id_asistencia INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    fecha DATE NOT NULL,
    hora_entrada TIME NOT NULL,
    hora_salida TIME NOT NULL,
    minutos_tarde INT NOT NULL,
    observaciones TEXT
);

-- 🔗 Relaciones
ALTER TABLE empleados
  ADD CONSTRAINT fk_empleado_departamento FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento),
  ADD CONSTRAINT fk_empleado_puesto FOREIGN KEY (id_puesto) REFERENCES puestos(id_puesto);

ALTER TABLE nomina
  ADD CONSTRAINT fk_nomina_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado);

ALTER TABLE evaluaciones
  ADD CONSTRAINT fk_eval_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado);

ALTER TABLE empleado_capacitaciones
  ADD CONSTRAINT fk_emp_cap_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),
  ADD CONSTRAINT fk_emp_cap_capacitacion FOREIGN KEY (id_capacitacion) REFERENCES capacitaciones(id_capacitacion);

ALTER TABLE vacaciones
  ADD CONSTRAINT fk_vacaciones_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado);

ALTER TABLE asistencias
  ADD CONSTRAINT fk_asistencias_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado);
