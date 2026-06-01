USE centro_salud;

INSERT INTO empleado VALUES
(1001,'Carlos Ramirez','Cra 10 #20-30','Bogota','1980-03-12','MEDICO'),
(1002,'Ana Gomez','Calle 45 #8-15','Bogota','1985-07-22','MEDICO'),
(1003,'Luis Torres','Av 1 #5-60','Soacha','1978-11-02','MEDICO'),
(1004,'Marta Diaz','Cra 50 #3-12','Bogota','1990-01-25','MEDICO'),
(1005,'Jorge Peña','Calle 80 #14-9','Chia','1982-09-18','MEDICO'),
(1006,'Diego Herrera','Cra 100 #20-10','Bogota','1979-05-10','MEDICO'),
(1007,'Patricia Suarez','Calle 80 #30-15','Bogota','1983-11-18','MEDICO'),
(1008,'Ricardo Leon','Cra 15 #40-22','Chia','1986-04-01','MEDICO'),
(2001,'Sofia Lopez','Cra 7 #40-10','Bogota','1992-05-30','AUXILIAR'),
(2002,'Pedro Ruiz','Calle 12 #2-44','Soacha','1988-12-14','VIGILANTE'),
(2003,'Laura Mesa','Av 68 #30-20','Bogota','1995-08-08','ADMINISTRATIVO'),
(2004,'Camila Torres','Cra 11 #18-22','Bogota','1991-04-11','AUXILIAR'),
(2005,'Miguel Castro','Calle 5 #60-14','Chia','1989-10-17','ADMINISTRATIVO');

INSERT INTO medico VALUES
(1001,'LIC-001','Cardiologia','TITULAR'),
(1002,'LIC-002','Cardiologia','INTERINO'),
(1003,'LIC-003','Pediatria','TITULAR'),
(1004,'LIC-004','Pediatria','SUSTITUTO'),
(1005,'LIC-005','Dermatologia','TITULAR'),
(1006,'LIC-006','Neurologia','TITULAR'),
(1007,'LIC-007','Ginecologia','INTERINO'),
(1008,'LIC-008','Ortopedia','TITULAR');

INSERT INTO telefono_empleado VALUES
(1001,'3001112233'),(1001,'6014567890'),(1002,'3002223344'),
(1003,'3003334455'),(1004,'3004445566'),(1005,'3005556677'),
(1006,'3006667788'),(1007,'3007778899'),(1008,'3008889900'),
(2001,'3101111111'),(2002,'3102222222'),(2003,'3103333333'),
(2004,'3104444444'),(2005,'3105555555');

INSERT INTO paciente VALUES
(3001,'Juan Perez','Cra 15 #22-10','Bogota','2000-04-10',1001),
(3002,'Maria Rojas','Calle 33 #9-5','Bogota','1998-06-21',1001),
(3003,'Carlos Niño','Av 9 #12-30','Soacha','2015-02-14',1003),
(3004,'Elena Vargas','Cra 4 #18-7','Bogota','2012-10-01',1003),
(3005,'Andres Soto','Calle 60 #5-9','Chia','1990-03-03',1005),
(3006,'Lucia Mora','Cra 20 #40-2','Bogota','1975-12-19',1002),
(3007,'Miguel Castro','Cra 10 #8-22','Bogota','1995-03-10',1006),
(3008,'Laura Sanchez','Calle 70 #10-5','Bogota','1998-08-12',1007),
(3009,'Felipe Duarte','Cra 6 #12-44','Chia','2001-01-25',1008),
(3010,'Natalia Rojas','Av Boyaca #30-10','Bogota','1997-06-20',1001),
(3011,'Daniel Gomez','Cra 80 #22-18','Bogota','1988-11-11',1006),
(3012,'Paula Rodriguez','Calle 100 #20-50','Bogota','1999-04-05',1007);

INSERT INTO telefono_paciente VALUES
(3001,'3201111111'),(3002,'3202222222'),(3003,'3203333333'),
(3004,'3204444444'),(3005,'3205555555'),(3006,'3206666666'),
(3007,'3207777777'),(3008,'3208888888'),(3009,'3209999999'),
(3010,'3211111111'),(3011,'3212222222'),(3012,'3213333333');

INSERT INTO diagnostico (enfermedad,fecha,cc_medico,cc_paciente) VALUES
('Hipertension','2025-01-15',1001,3001),
('Hipertension','2025-02-10',1001,3002),
('Arritmia','2025-03-05',1002,3006),
('Asma','2025-01-20',1003,3003),
('Asma','2025-04-12',1003,3004),
('Dermatitis','2025-02-28',1005,3005),
('Hipertension','2025-05-01',1002,3006),
('Migraña','2025-06-01',1006,3007),
('Fractura de Radio','2025-06-05',1008,3009),
('Gripe','2025-06-10',1001,3010),
('Migraña','2025-06-15',1006,3011),
('Control Prenatal','2025-06-20',1007,3008),
('Control Prenatal','2025-07-01',1007,3012);

INSERT INTO horario (dia_semana,hora_inicio,hora_fin,cc_medico) VALUES
('LUNES','08:00:00','12:00:00',1001),
('MIERCOLES','14:00:00','18:00:00',1001),
('MARTES','08:00:00','12:00:00',1002),
('LUNES','07:00:00','11:00:00',1003),
('JUEVES','13:00:00','17:00:00',1004),
('VIERNES','09:00:00','13:00:00',1005),
('LUNES','08:00:00','16:00:00',1006),
('MARTES','08:00:00','15:00:00',1007),
('VIERNES','08:00:00','14:00:00',1008);

INSERT INTO periodo_trabajo (fecha_ingreso,fecha_retiro,cc_medico) VALUES
('2023-02-01','2023-06-30',1004),
('2024-03-15','2024-09-15',1004),
('2025-04-01',NULL,1004);

INSERT INTO vacaciones (fecha_inicio,fecha_fin,tipo,cc_empleado) VALUES
('2025-01-02','2025-01-15','DISFRUTADA',1001),
('2025-07-01','2025-07-15','PLANIFICADA',1001),
('2025-06-10','2025-06-24','PLANIFICADA',1003),
('2025-03-01','2025-03-10','DISFRUTADA',1005),
('2025-12-20','2026-01-05','PLANIFICADA',1002),
('2025-02-05','2025-02-12','DISFRUTADA',2001),
('2025-08-01','2025-08-14','PLANIFICADA',2003);
