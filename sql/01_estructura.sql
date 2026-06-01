DROP DATABASE IF EXISTS centro_salud;

CREATE DATABASE centro_salud
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE centro_salud;

CREATE TABLE empleado (
    cc BIGINT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    municipio_residencia VARCHAR(80) NOT NULL,
    f_nacimiento DATE,
    tipo VARCHAR(20) NOT NULL,
    PRIMARY KEY (cc),
    CONSTRAINT chk_tipo_empleado CHECK (tipo IN ('MEDICO','AUXILIAR','VIGILANTE','ADMINISTRATIVO'))
);

CREATE TABLE medico (
    cc BIGINT NOT NULL,
    numero_licencia VARCHAR(30) NOT NULL,
    especialidad VARCHAR(80) NOT NULL,
    tipo_medico VARCHAR(20) NOT NULL,
    PRIMARY KEY (cc),
    UNIQUE KEY uk_licencia (numero_licencia),
    CONSTRAINT fk_medico_empleado FOREIGN KEY (cc) REFERENCES empleado(cc) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT chk_tipo_medico CHECK (tipo_medico IN ('TITULAR','INTERINO','SUSTITUTO'))
);

CREATE TABLE telefono_empleado (
    cc_empleado BIGINT NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    PRIMARY KEY (cc_empleado, telefono),
    CONSTRAINT fk_tel_empleado FOREIGN KEY (cc_empleado) REFERENCES empleado(cc) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE paciente (
    cc BIGINT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    municipio_residencia VARCHAR(80) NOT NULL,
    f_nacimiento DATE,
    cc_medico BIGINT NOT NULL,
    PRIMARY KEY (cc),
    CONSTRAINT fk_paciente_medico FOREIGN KEY (cc_medico) REFERENCES medico(cc) ON UPDATE CASCADE
);

CREATE TABLE telefono_paciente (
    cc_paciente BIGINT NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    PRIMARY KEY (cc_paciente, telefono),
    CONSTRAINT fk_tel_paciente FOREIGN KEY (cc_paciente) REFERENCES paciente(cc) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE diagnostico (
    id_diag INT AUTO_INCREMENT,
    enfermedad VARCHAR(120) NOT NULL,
    fecha DATE NOT NULL,
    cc_medico BIGINT NOT NULL,
    cc_paciente BIGINT NOT NULL,
    PRIMARY KEY (id_diag),
    CONSTRAINT fk_diag_medico FOREIGN KEY (cc_medico) REFERENCES medico(cc) ON UPDATE CASCADE,
    CONSTRAINT fk_diag_paciente FOREIGN KEY (cc_paciente) REFERENCES paciente(cc) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE horario (
    id_horario INT AUTO_INCREMENT,
    dia_semana VARCHAR(10) NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    cc_medico BIGINT NOT NULL,
    PRIMARY KEY (id_horario),
    CONSTRAINT fk_horario_medico FOREIGN KEY (cc_medico) REFERENCES medico(cc) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_dia_semana CHECK (dia_semana IN ('LUNES','MARTES','MIERCOLES','JUEVES','VIERNES','SABADO','DOMINGO')),
    CONSTRAINT chk_horas CHECK (hora_inicio < hora_fin)
);

CREATE TABLE periodo_trabajo (
    id_periodo INT AUTO_INCREMENT,
    fecha_ingreso DATE NOT NULL,
    fecha_retiro DATE,
    cc_medico BIGINT NOT NULL,
    PRIMARY KEY (id_periodo),
    CONSTRAINT fk_periodo_medico FOREIGN KEY (cc_medico) REFERENCES medico(cc) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE vacaciones (
    id_vacaciones INT AUTO_INCREMENT,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    tipo VARCHAR(15) NOT NULL,
    cc_empleado BIGINT NOT NULL,
    PRIMARY KEY (id_vacaciones),
    CONSTRAINT fk_vacaciones_empleado FOREIGN KEY (cc_empleado) REFERENCES empleado(cc) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_tipo_vacaciones CHECK (tipo IN ('DISFRUTADA','PLANIFICADA')),
    CONSTRAINT chk_fechas_vacaciones CHECK (fecha_inicio <= fecha_fin)
);

CREATE INDEX idx_empleado_nombre ON empleado(nombre);
CREATE INDEX idx_paciente_nombre ON paciente(nombre);
CREATE INDEX idx_medico_especialidad ON medico(especialidad);
CREATE INDEX idx_diagnostico_fecha ON diagnostico(fecha);
CREATE INDEX idx_horario_dia ON horario(dia_semana);
CREATE INDEX idx_periodo_medico ON periodo_trabajo(cc_medico);
CREATE INDEX idx_vacaciones_empleado ON vacaciones(cc_empleado);
