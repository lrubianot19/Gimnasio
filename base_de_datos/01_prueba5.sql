CREATE DATABASE IF NOT EXISTS `gimnasio` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */;
USE `gimnasio`;

SET FOREIGN_KEY_CHECKS = 0;

-- ---------------------------------------------------------------------
-- 1. ESTRUCTURA DE TABLAS (DDL)
-- ---------------------------------------------------------------------

DROP TABLE IF EXISTS `clase_grupal`;
CREATE TABLE `clase_grupal` (
  `ID_Clase` int NOT NULL AUTO_INCREMENT,
  `Nombre_Clase` varchar(100) NOT NULL,
  `Descripcion_Clase` text,
  `Capacidad_Maxima` int NOT NULL,
  `Duracion_Minutos` int NOT NULL,
  `Nivel` varchar(45) DEFAULT NULL,
  `Estado_Clase` varchar(45) DEFAULT NULL,
  `Entrenador_ID_Entrenador` int NOT NULL,
  PRIMARY KEY (`ID_Clase`),
  KEY `fk_Clase_Grupal_Entrenador1_idx` (`Entrenador_ID_Entrenador`),
  CONSTRAINT `fk_Clase_Grupal_Entrenador1` FOREIGN KEY (`Entrenador_ID_Entrenador`) REFERENCES `entrenador` (`ID_Entrenador`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `cliente`;
CREATE TABLE `cliente` (
  `ID_Cliente` int NOT NULL AUTO_INCREMENT,
  `Fecha_Registro` timestamp NULL DEFAULT NULL,
  `Persona_ID_Persona` int NOT NULL,
  PRIMARY KEY (`ID_Cliente`),
  KEY `fk_Cliente_Persona1_idx` (`Persona_ID_Persona`),
  CONSTRAINT `fk_Cliente_Persona1` FOREIGN KEY (`Persona_ID_Persona`) REFERENCES `persona` (`ID_Persona`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `detalle_rutina`;
CREATE TABLE `detalle_rutina` (
  `ID_Detalle` int NOT NULL AUTO_INCREMENT,
  `Series` int NOT NULL,
  `Repeticiones` int NOT NULL,
  `Peso_Kg` decimal(8,2) NOT NULL,
  `Descanso_Segundos` int NOT NULL,
  `Orden_Ejecucion` int DEFAULT NULL,
  `Rutina_ID_Rutina` int NOT NULL,
  `Ejercicio_ID_Ejercicio` int NOT NULL,
  PRIMARY KEY (`ID_Detalle`),
  KEY `fk_Detalle_Rutina_Rutina1_idx` (`Rutina_ID_Rutina`),
  KEY `fk_Detalle_Rutina_Ejercicio1_idx` (`Ejercicio_ID_Ejercicio`),
  CONSTRAINT `fk_Detalle_Rutina_Ejercicio1` FOREIGN KEY (`Ejercicio_ID_Ejercicio`) REFERENCES `ejercicio` (`ID_Ejercicio`),
  CONSTRAINT `fk_Detalle_Rutina_Rutina1` FOREIGN KEY (`Rutina_ID_Rutina`) REFERENCES `rutina` (`ID_Rutina`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `ejercicio`;
CREATE TABLE `ejercicio` (
  `ID_Ejercicio` int NOT NULL AUTO_INCREMENT,
  `Nombre_Ejercicio` varchar(100) NOT NULL,
  `Tipo_Ejercicio` varchar(45) NOT NULL,
  `Nivel_Dificultad` varchar(45) DEFAULT NULL,
  `Musculo_Principal` varchar(45) DEFAULT NULL,
  `Uso_Maquina` tinyint DEFAULT NULL,
  PRIMARY KEY (`ID_Ejercicio`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `entrenador`;
CREATE TABLE `entrenador` (
  `ID_Entrenador` int NOT NULL AUTO_INCREMENT,
  `Fecha_Contratacion` timestamp NULL DEFAULT NULL,
  `Especialidad` varchar(45) DEFAULT NULL,
  `Salario` decimal(10,2) DEFAULT NULL,
  `Persona_ID_Persona` int NOT NULL,
  PRIMARY KEY (`ID_Entrenador`),
  KEY `fk_Entrenador_Persona1_idx` (`Persona_ID_Persona`),
  CONSTRAINT `fk_Entrenador_Persona1` FOREIGN KEY (`Persona_ID_Persona`) REFERENCES `persona` (`ID_Persona`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `horario_clase`;
CREATE TABLE `horario_clase` (
  `ID_Horario` int NOT NULL AUTO_INCREMENT,
  `Dia_Semana` int NOT NULL,
  `Hora_Inicio` time NOT NULL,
  `Hora_Fin` time NOT NULL,
  `Cupos_Disponibles` int NOT NULL,
  `Clase_Grupal_ID_Clase` int NOT NULL,
  PRIMARY KEY (`ID_Horario`),
  KEY `fk_Horario_Clase_Clase_Grupal1_idx` (`Clase_Grupal_ID_Clase`),
  CONSTRAINT `fk_Horario_Clase_Clase_Grupal1` FOREIGN KEY (`Clase_Grupal_ID_Clase`) REFERENCES `clase_grupal` (`ID_Clase`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `inscripcion_clase`;
CREATE TABLE `inscripcion_clase` (
  `ID_Inscripcion` int NOT NULL AUTO_INCREMENT,
  `Fecha_Inscripcion` timestamp NULL DEFAULT NULL,
  `Estado_Inscripcion` varchar(45) DEFAULT NULL,
  `Cliente_ID_Cliente` int NOT NULL,
  `Horario_Clase_ID_Horario` int NOT NULL,
  PRIMARY KEY (`ID_Inscripcion`),
  KEY `fk_Inscripcion_Clase_Cliente1_idx` (`Cliente_ID_Cliente`),
  KEY `fk_Inscripcion_Clase_Horario_Clase1_idx` (`Horario_Clase_ID_Horario`),
  CONSTRAINT `fk_Inscripcion_Clase_Cliente1` FOREIGN KEY (`Cliente_ID_Cliente`) REFERENCES `cliente` (`ID_Cliente`),
  CONSTRAINT `fk_Inscripcion_Clase_Horario_Clase1` FOREIGN KEY (`Horario_Clase_ID_Horario`) REFERENCES `horario_clase` (`ID_Horario`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `membresia`;
CREATE TABLE `membresia` (
  `ID_Membresia` int NOT NULL AUTO_INCREMENT,
  `Fecha_Inicio` date NOT NULL,
  `Fecha_Fin` date NOT NULL,
  `Estado_Membresia` varchar(45) DEFAULT NULL,
  `Observaciones` text,
  `Plan_Gimnasio_ID_Plan` int NOT NULL,
  `Cliente_ID_Cliente` int NOT NULL,
  PRIMARY KEY (`ID_Membresia`),
  KEY `fk_Membresia_Plan_Gimnasio_idx` (`Plan_Gimnasio_ID_Plan`),
  KEY `fk_Membresia_Cliente1_idx` (`Cliente_ID_Cliente`),
  CONSTRAINT `fk_Membresia_Cliente1` FOREIGN KEY (`Cliente_ID_Cliente`) REFERENCES `cliente` (`ID_Cliente`),
  CONSTRAINT `fk_Membresia_Plan_Gimnasio` FOREIGN KEY (`Plan_Gimnasio_ID_Plan`) REFERENCES `plan_gimnasio` (`ID_Plan`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `pago`;
CREATE TABLE `pago` (
  `ID_Pago` int NOT NULL AUTO_INCREMENT,
  `Monto` decimal(10,2) NOT NULL,
  `Fecha_Pago` timestamp NOT NULL,
  `Metodo_Pago` varchar(45) NOT NULL,
  `Referencia_Pago` text,
  `Membresia_ID_Membresia` int NOT NULL,
  PRIMARY KEY (`ID_Pago`),
  KEY `fk_Pago_Membresia1_idx` (`Membresia_ID_Membresia`),
  CONSTRAINT `fk_Pago_Membresia1` FOREIGN KEY (`Membresia_ID_Membresia`) REFERENCES `membresia` (`ID_Membresia`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `persona`;
CREATE TABLE `persona` (
  `ID_Persona` int NOT NULL AUTO_INCREMENT,
  `Nombres` varchar(45) NOT NULL,
  `Apellidos` varchar(45) NOT NULL,
  `Tipo_Documento` varchar(2) NOT NULL,
  `Numero_Documento` varchar(45) NOT NULL,
  `Fecha_Nacimiento` date NOT NULL,
  `Telefono` varchar(45) NOT NULL,
  `Correo_Electronico` varchar(100) NOT NULL,
  `Genero` varchar(1) NOT NULL,
  `Estado` varchar(45) NOT NULL,
  PRIMARY KEY (`ID_Persona`),
  UNIQUE KEY `Numero_Documento_UNIQUE` (`Numero_Documento`),
  UNIQUE KEY `Telefono_UNIQUE` (`Telefono`),
  UNIQUE KEY `Correo_Electronico_UNIQUE` (`Correo_Electronico`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `plan_gimnasio`;
CREATE TABLE `plan_gimnasio` (
  `ID_Plan` int NOT NULL AUTO_INCREMENT,
  `Nombre_Plan` varchar(45) DEFAULT NULL,
  `Descripcion_Plan` text,
  `Duracion_Dias` int NOT NULL,
  `Precio_Plan` decimal(10,2) NOT NULL,
  `Acceso_Entrenador` tinyint DEFAULT NULL,
  `Acceso_Clases` tinyint DEFAULT NULL,
  PRIMARY KEY (`ID_Plan`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `rutina`;
CREATE TABLE `rutina` (
  `ID_Rutina` int NOT NULL AUTO_INCREMENT,
  `Nombre_Rutina` varchar(100) NOT NULL,
  `Descripcion_Rutina` text,
  `Fecha_Creacion` timestamp NULL DEFAULT NULL,
  `Duracion_Dias` int DEFAULT NULL,
  `Objetivo_Rutina` varchar(45) DEFAULT NULL,
  `Cliente_ID_Cliente` int NOT NULL,
  `Entrenador_ID_Entrenador` int NOT NULL,
  PRIMARY KEY (`ID_Rutina`),
  KEY `fk_Rutina_Cliente1_idx` (`Cliente_ID_Cliente`),
  KEY `fk_Rutina_Entrenador1_idx` (`Entrenador_ID_Entrenador`),
  CONSTRAINT `fk_Rutina_Cliente1` FOREIGN KEY (`Cliente_ID_Cliente`) REFERENCES `cliente` (`ID_Cliente`),
  CONSTRAINT `fk_Rutina_Entrenador1` FOREIGN KEY (`Entrenador_ID_Entrenador`) REFERENCES `entrenador` (`ID_Entrenador`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 2. INSERCIÓN DE DATOS (DML)
-- ---------------------------------------------------------------------

INSERT INTO `persona` VALUES 
(1,'Ana María','Rodríguez Pérez','CC','12345678','1990-05-15','3101234567','anamaria.rodriguez@gmail.com','F','ACTIVO'),
(2,'Carlos Andrés','Pérez Gómez','CC','87654321','1988-11-22','3207654321','carlosandres.perez@hotmail.com','M','ACTIVO'),
(3,'María Fernanda','González López','CE','23456789','1995-03-10','3112345678','mariafernanda.gonzalez@gmail.com','F','ACTIVO'),
(4,'Juan David','Martínez Castro','CC','98765432','1985-07-18','3128765432','juandavid.martinez@hotmail.com','M','ACTIVO'),
(5,'Laura Valentina','Sánchez Ramírez','CC','34567890','1992-09-25','3133456789','laurav.sanchez@gmail.com','F','ACTIVO'),
(6,'Pedro Antonio','Ramírez Torres','CE','45678901','1987-12-03','3144567890','pedroantonio.ramirez@hotmail.com','M','ACTIVO'),
(7,'Sofía Alejandra','Torres Díaz','CC','56789012','1998-06-14','3155678901','sofiaalejandra.torres@gmail.com','F','ACTIVO'),
(8,'Diego Fernando','López Medina','CC','67890123','1983-04-28','3166789012','diegofernando.lopez@hotmail.com','M','ACTIVO'),
(9,'Valentina María','Díaz Vargas','CE','78901234','1991-08-19','3177890123','valentinamaria.diaz@gmail.com','F','ACTIVO'),
(10,'Andrés Felipe','García Ruiz','CC','89012345','1986-10-31','3188901234','andresfelipe.garcia@hotmail.com','M','ACTIVO'),
(11,'Camila Andrea','Fernández Moreno','CC','90123456','1994-02-11','3199012345','camilaandrea.fdez@gmail.com','F','ACTIVO'),
(12,'Felipe Andrés','Mendoza Salazar','CC','11223344','1989-09-07','3101122334','felipeandres.mendoza@hotmail.com','M','ACTIVO'),
(13,'Daniela Cristina','Ortiz León','CE','22334455','1996-11-29','3112233445','danielacristina.ortiz@gmail.com','F','ACTIVO'),
(14,'Alejandro José','Reyes Castro','CC','33445566','1984-05-21','3123344556','alejandrojose.reyes@hotmail.com','M','ACTIVO'),
(15,'Natalia Isabel','Gutiérrez Rojas','CC','44556677','1993-07-16','3134455667','nataliaisabel.gutierrez@gmail.com','F','ACTIVO'),
(16,'Jorge Luis','Rojas Paredes','CC','55667788','1982-01-09','3145566778','jorgeluis.rojas@hotmail.com','M','ACTIVO'),
(17,'Vanessa Alexandra','Flores Mora','CE','66778899','1997-04-13','3156677889','vanessaalexandra.flores@gmail.com','F','ACTIVO'),
(18,'Javier Alejandro','Mora Santos','CC','77889900','1988-08-22','3167788990','javieralejandro.mora@hotmail.com','M','ACTIVO'),
(19,'Andrea Juliana','León Agudelo','PP','ABC123456','1999-12-25','3178899001','andreajuliana.leon@gmail.com','F','ACTIVO'),
(20,'David Santiago','Castro Gómez','CC','99001122','1985-03-30','3189900112','davidsantiago.castro@hotmail.com','M','ACTIVO'),
(21,'Valeria Isabel','Núñez Pineda','CC','10111213','1991-06-07','3191011123','valeriaisabel.nunez@gmail.com','F','ACTIVO'),
(22,'Luis Eduardo','Silva Calderón','CE','14151617','1987-09-18','3101415167','luiseduardo.silva@hotmail.com','M','ACTIVO'),
(23,'Paula Andrea','Vargas Restrepo','CC','18192021','1994-11-03','3111819202','paulaandrea.vargas@gmail.com','F','ACTIVO'),
(24,'Óscar Iván','Castillo Marín','CC','22232425','1983-02-14','3122223242','oscarivan.castillo@hotmail.com','M','ACTIVO'),
(25,'Tatiana María','Romero Giraldo','PP','XYZ789012','1996-08-27','3132627282','tatianamaria.romero@gmail.com','F','ACTIVO'),
(26,'Héctor Fabián','Salazar Bedoya','CC','29303132','1989-10-09','3142930313','hectorfabian.salazar@hotmail.com','M','ACTIVO'),
(27,'Jimena Paola','Cruz Benítez','CC','33343536','1992-01-20','3153334353','jimenapaola.cruz@gmail.com','F','ACTIVO'),
(28,'Santiago José','Santos Ramírez','CE','37383940','1986-05-05','3163738394','santiagojose.santos@hotmail.com','M','ACTIVO'),
(29,'Isabella María','Paredes Jiménez','CC','41424344','1998-12-15','3174142434','isabellamaria.paredes@gmail.com','F','ACTIVO'),
(30,'Gustavo Alberto','Molina Herrera','CC','45464748','1984-07-30','3184546474','gustavoalberto.molina@hotmail.com','M','ACTIVO'),
(81,'Laura Cristina','Méndez Ramírez','CC','99123456','1985-04-12','3109876543','lauracristina.mendez@gmail.com','F','ACTIVO'),
(82,'Carlos Alberto','Ruiz Hernández','CC','99234567','1982-08-25','3208765432','carlosalberto.ruiz@hotmail.com','M','ACTIVO'),
(83,'Andrea Carolina','Luna Quintero','CE','99345678','1990-11-03','3117654321','andreacarolina.luna@gmail.com','F','ACTIVO'),
(84,'Jorge Eduardo','Vega Sánchez','CC','99456789','1987-02-18','3126543210','jorgeeduardo.vega@hotmail.com','M','ACTIVO'),
(85,'Valentina Isabel','Paz García','CC','99567890','1992-07-07','3135432109','valentinaisabel.paz@gmail.com','F','ACTIVO'),
(86,'Diego Alejandro','Ramos Castillo','PP','XYZ456789','1984-12-01','3144321098','diegoalejandro.ramos@hotmail.com','M','ACTIVO'),
(87,'Sofía Margarita','Cruz Medina','CC','99678901','1991-09-14','3153210987','sofiamargarita.cruz@gmail.com','F','ACTIVO'),
(88,'Felipe Andrés','Torres Gómez','CC','99789012','1986-05-30','3162109876','felipeandres.torres@hotmail.com','M','ACTIVO'),
(89,'Daniela Fernanda','Gómez Restrepo','CE','99890123','1993-10-22','3171098765','danielafernanda.gomez@gmail.com','F','ACTIVO'),
(90,'Andrés Felipe','Castro López','CC','99901234','1988-03-09','3180987654','andresfelipe.castro@hotmail.com','M','ACTIVO');

INSERT INTO `cliente` VALUES 
(1,'2026-12-09 05:00:00',21),(2,'2026-12-09 05:00:00',12),(3,'2026-12-09 05:00:00',1),(4,'2026-12-09 05:00:00',22),(5,'2026-12-09 05:00:00',23),(6,'2026-12-09 05:00:00',24),(7,'2026-12-09 05:00:00',13),(8,'2026-12-09 05:00:00',3),(9,'2026-12-09 05:00:00',26),(10,'2026-12-09 05:00:00',27),(11,'2026-12-09 05:00:00',14),(12,'2026-12-09 05:00:00',5),(13,'2026-12-09 05:00:00',28),(14,'2026-12-09 05:00:00',29),(15,'2026-12-09 05:00:00',15),(16,'2026-12-09 05:00:00',30),(17,'2026-12-09 05:00:00',6),(18,'2026-12-09 05:00:00',16),(19,'2026-12-09 05:00:00',7),(20,'2026-12-09 05:00:00',17),(21,'2026-12-09 05:00:00',8),(22,'2026-12-09 05:00:00',18),(23,'2026-12-09 05:00:00',9),(24,'2026-12-09 05:00:00',2),(25,'2026-12-09 05:00:00',10),(26,'2026-12-09 05:00:00',11),(27,'2026-12-09 05:00:00',4),(28,'2026-12-09 05:00:00',20),(29,'2026-12-09 05:00:00',19),(30,'2026-12-09 05:00:00',25);

INSERT INTO `entrenador` VALUES 
(1,'2024-01-15 05:00:00','YOGA',2500000.00,81),(2,'2023-06-01 05:00:00','PESAS',2800000.00,82),(3,'2024-03-10 05:00:00','CROSSFIT',2300000.00,83),(4,'2023-09-01 05:00:00','SPINNING',2700000.00,84),(5,'2024-05-20 05:00:00','FUNCIONAL',2200000.00,85),(6,'2023-12-01 05:00:00','ZUMBA',2600000.00,86),(7,'2024-02-15 05:00:00','KICKBOXING',2400000.00,87),(8,'2023-07-01 05:00:00','PESAS',2900000.00,88),(9,'2024-04-01 05:00:00','YOGA',2100000.00,89),(10,'2023-10-01 05:00:00','CROSSFIT',2550000.00,90);

INSERT INTO `plan_gimnasio` VALUES 
(1,'Básico Mensual','Acceso al gimnasio de lunes a viernes',30,120000.00,0,0),
(2,'Básico Trimestral','Acceso al gimnasio de lunes a viernes',90,320000.00,0,0),
(3,'Premium Mensual','Acceso total + entrenador personal 1 vez por semana',30,180000.00,1,1),
(4,'Premium Trimestral','Acceso total + entrenador personal 1 vez por semana',90,480000.00,1,1),
(5,'VIP Mensual','Acceso total + entrenador personal 3 veces por semana + clases incluidas',30,250000.00,1,1),
(6,'VIP Trimestral','Acceso total + entrenador personal 3 veces por semana + clases incluidas',90,650000.00,1,1);

INSERT INTO `membresia` VALUES 
(1,'2026-07-01','2026-07-31','ACTIVA','Membresía Básica Mensual - Cliente 2 (activa)',1,2),(2,'2026-07-01','2026-07-31','ACTIVA','Membresía Básica Mensual - Cliente 6 (activa)',1,6),(3,'2026-07-01','2026-07-31','ACTIVA','Membresía Básica Mensual - Cliente 11 (activa)',1,11),(4,'2026-07-01','2026-07-31','ACTIVA','Membresía Básica Mensual - Cliente 17 (activa)',1,17),(5,'2026-07-01','2026-07-31','ACTIVA','Membresía Básica Mensual - Cliente 22 (activa)',1,22),(6,'2026-07-01','2026-07-31','ACTIVA','Membresía Básica Mensual - Cliente 27 (activa)',1,27),(7,'2026-07-01','2026-09-29','ACTIVA','Membresía Básica Trimestral - Cliente 4 (activa)',2,4),(8,'2026-07-01','2026-09-29','ACTIVA','Membresía Básica Trimestral - Cliente 9 (activa)',2,9),(9,'2026-07-01','2026-09-29','ACTIVA','Membresía Básica Trimestral - Cliente 15 (activa)',2,15),(10,'2026-07-01','2026-09-29','ACTIVA','Membresía Básica Trimestral - Cliente 20 (activa)',2,20),(11,'2026-07-01','2026-09-29','ACTIVA','Membresía Básica Trimestral - Cliente 25 (activa)',2,25),(12,'2026-07-01','2026-09-29','ACTIVA','Membresía Básica Trimestral - Cliente 30 (activa)',2,30),(13,'2026-07-01','2026-07-31','ACTIVA','Membresía Premium Mensual - Cliente 1 (activa)',3,1),(14,'2026-07-01','2026-07-31','ACTIVA','Membresía Premium Mensual - Cliente 8 (activa)',3,8),(15,'2026-07-01','2026-07-31','ACTIVA','Membresía Premium Mensual - Cliente 13 (activa)',3,13),(16,'2026-07-01','2026-07-31','ACTIVA','Membresía Premium Mensual - Cliente 18 (activa)',3,18),(17,'2026-07-01','2026-07-31','ACTIVA','Membresía Premium Mensual - Cliente 23 (activa)',3,23),(18,'2026-07-01','2026-07-31','ACTIVA','Membresía Premium Mensual - Cliente 29 (activa)',3,29),(19,'2026-07-01','2026-09-29','ACTIVA','Membresía Premium Trimestral - Cliente 5 (activa)',4,5),(20,'2026-07-01','2026-09-29','ACTIVA','Membresía Premium Trimestral - Cliente 12 (activa)',4,12),(21,'2026-07-01','2026-09-29','ACTIVA','Membresía Premium Trimestral - Cliente 19 (activa)',4,19),(22,'2026-07-01','2026-09-29','ACTIVA','Membresía Premium Trimestral - Cliente 26 (activa)',4,26),(23,'2026-07-01','2026-07-31','ACTIVA','Membresía VIP Mensual - Cliente 3 (activa)',5,3),(24,'2026-07-01','2026-07-31','ACTIVA','Membresía VIP Mensual - Cliente 10 (activa)',5,10),(25,'2026-07-01','2026-07-31','ACTIVA','Membresía VIP Mensual - Cliente 16 (activa)',5,16),(26,'2026-07-01','2026-07-31','ACTIVA','Membresía VIP Mensual - Cliente 24 (activa)',5,24),(27,'2026-07-01','2026-09-29','ACTIVA','Membresía VIP Trimestral - Cliente 7 (activa)',6,7),(28,'2026-07-01','2026-09-29','ACTIVA','Membresía VIP Trimestral - Cliente 14 (activa)',6,14),(29,'2026-07-01','2026-09-29','ACTIVA','Membresía VIP Trimestral - Cliente 21 (activa)',6,21),(30,'2026-07-01','2026-09-29','ACTIVA','Membresía VIP Trimestral - Cliente 28 (activa)',6,28);

INSERT INTO `pago` VALUES 
(1,180000.00,'2025-01-15 15:30:00','TARJETA','REF-001-2025',1),(2,120000.00,'2025-02-01 14:15:00','EFECTIVO','REF-002-2025',2),(3,250000.00,'2025-03-10 16:45:00','TRANSFERENCIA','REF-003-2025',3),(4,320000.00,'2025-04-05 13:00:00','TARJETA','REF-004-2025',4),(5,480000.00,'2025-05-20 19:30:00','EFECTIVO','REF-005-2025',5),(6,120000.00,'2025-01-01 15:00:00','TARJETA','REF-006-2025',6),(7,650000.00,'2025-06-01 21:20:00','TRANSFERENCIA','REF-007-2025',7),(8,180000.00,'2025-02-15 14:45:00','EFECTIVO','REF-008-2025',8),(9,320000.00,'2025-03-01 16:10:00','TARJETA','REF-009-2025',9),(10,250000.00,'2025-04-10 18:50:00','TRANSFERENCIA','REF-010-2025',10),(11,120000.00,'2025-06-15 13:30:00','EFECTIVO','REF-011-2025',11),(12,480000.00,'2025-01-20 20:00:00','TARJETA','REF-012-2025',12),(13,180000.00,'2025-05-01 15:20:00','TRANSFERENCIA','REF-013-2025',13),(14,650000.00,'2025-02-10 17:40:00','EFECTIVO','REF-014-2025',14),(15,320000.00,'2025-03-15 14:00:00','TARJETA','REF-015-2025',15),(16,250000.00,'2025-04-01 19:10:00','TRANSFERENCIA','REF-016-2025',16),(17,120000.00,'2025-05-10 16:30:00','EFECTIVO','REF-017-2025',17),(18,180000.00,'2025-06-01 21:50:00','TARJETA','REF-018-2025',18),(19,480000.00,'2025-01-05 13:45:00','TRANSFERENCIA','REF-019-2025',19),(20,320000.00,'2025-02-20 18:20:00','EFECTIVO','REF-020-2025',20),(21,650000.00,'2025-03-01 15:00:00','TARJETA','REF-021-2025',21),(22,120000.00,'2025-04-15 14:30:00','TRANSFERENCIA','REF-022-2025',22),(23,180000.00,'2025-05-20 16:45:00','EFECTIVO','REF-023-2025',23),(24,250000.00,'2025-06-10 20:20:00','TARJETA','REF-024-2025',24),(25,320000.00,'2025-01-10 19:00:00','TRANSFERENCIA','REF-025-2025',25),(26,480000.00,'2025-02-01 13:15:00','EFECTIVO','REF-026-2025',26),(27,120000.00,'2025-03-20 17:30:00','TARJETA','REF-027-2025',27),(28,650000.00,'2025-04-05 22:40:00','TRANSFERENCIA','REF-028-2025',28),(29,180000.00,'2025-05-15 14:50:00','EFECTIVO','REF-029-2025',29),(30,320000.00,'2025-06-01 15:30:00','TARJETA','REF-030-2025',30);

INSERT INTO `clase_grupal` VALUES 
(11,'Yoga Matutino','Clase de yoga para todos los niveles',20,60,'PRINCIPIANTE','PROGRAMADA',1),(12,'Pesas Avanzado','Entrenamiento de pesas para avanzados',15,75,'AVANZADO','PROGRAMADA',2),(13,'CrossFit WOD','Workout del día intensivo',12,60,'INTERMEDIO','PROGRAMADA',3),(14,'Spinning Challenge','Ciclo indoor de alta intensidad',25,45,'AVANZADO','PROGRAMADA',4),(15,'Funcional Full','Entrenamiento funcional completo',16,70,'INTERMEDIO','PROGRAMADA',5),(16,'Zumba Cardio','Ritmos latinos para quemar grasa',30,50,'PRINCIPIANTE','PROGRAMADA',6),(17,'Kickboxing','Entrenamiento de combate',14,55,'INTERMEDIO','PROGRAMADA',7),(18,'Pesas Intermedio','Entrenamiento de pesas nivel intermedio',18,65,'INTERMEDIO','PROGRAMADA',8),(19,'Yoga Relajación','Yoga para estirar y relajar',22,60,'PRINCIPIANTE','PROGRAMADA',9),(20,'CrossFit Fund','Fundamentos de CrossFit',12,50,'PRINCIPIANTE','PROGRAMADA',10);

INSERT INTO `horario_clase` VALUES 
(1,3,'18:00:00','19:00:00',20,11),(2,4,'18:30:00','19:30:00',20,11),(3,5,'19:00:00','20:00:00',20,11),(4,6,'18:00:00','19:00:00',20,11),(5,3,'18:00:00','19:15:00',15,12),(6,4,'18:00:00','19:15:00',15,12),(7,5,'18:00:00','19:15:00',15,12),(8,3,'18:00:00','19:00:00',12,13),(9,4,'18:30:00','19:30:00',12,13),(10,6,'19:00:00','20:00:00',12,13),(11,3,'19:00:00','19:45:00',25,14),(12,4,'19:00:00','19:45:00',25,14),(13,6,'18:00:00','18:45:00',25,14),(14,3,'18:00:00','19:10:00',16,15),(15,4,'18:30:00','19:40:00',16,15),(16,5,'19:00:00','20:10:00',16,15),(17,3,'18:30:00','19:20:00',30,16),(18,4,'18:30:00','19:20:00',30,16),(19,6,'18:00:00','18:50:00',30,16),(20,3,'20:00:00','20:55:00',14,17),(21,5,'20:00:00','20:55:00',14,17),(22,3,'18:00:00','19:05:00',18,18),(23,4,'18:30:00','19:35:00',18,18),(24,5,'19:00:00','20:05:00',18,18),(25,3,'18:00:00','19:00:00',22,19),(26,4,'18:30:00','19:30:00',22,19),(27,6,'19:00:00','20:00:00',22,19),(28,3,'18:00:00','18:50:00',12,20),(29,4,'18:30:00','19:20:00',12,20),(30,6,'19:00:00','19:50:00',12,20);

INSERT INTO `inscripcion_clase` VALUES 
(61,'2026-12-10 13:00:00','CONFIRMADA',1,1),(62,'2026-12-10 14:00:00','CONFIRMADA',2,2),(63,'2026-12-10 12:30:00','CONFIRMADA',3,3),(64,'2026-12-10 15:00:00','CANCELADA',4,4),(65,'2026-12-10 16:00:00','CONFIRMADA',5,5),(66,'2026-12-10 13:00:00','ASISTIDA',6,6),(67,'2026-12-10 17:00:00','CONFIRMADA',7,7),(68,'2026-12-10 19:00:00','FALTO',8,8),(69,'2026-12-10 14:00:00','CONFIRMADA',9,9),(70,'2026-12-10 20:00:00','CONFIRMADA',10,10),(71,'2026-12-10 21:00:00','ASISTIDA',11,11),(72,'2026-12-10 15:00:00','CONFIRMADA',12,12),(73,'2026-12-10 13:30:00','CANCELADA',13,13),(74,'2026-12-10 14:30:00','CONFIRMADA',14,14),(75,'2026-12-10 15:30:00','CONFIRMADA',15,15),(76,'2026-12-10 16:30:00','ASISTIDA',16,16),(77,'2026-12-10 17:30:00','CONFIRMADA',17,17),(78,'2026-12-10 18:30:00','FALTO',18,18),(79,'2026-12-10 19:30:00','CONFIRMADA',19,19),(80,'2026-12-10 20:30:00','CONFIRMADA',20,20),(81,'2026-12-10 13:00:00','CONFIRMADA',21,21),(82,'2026-12-10 14:00:00','CANCELADA',22,22),(83,'2026-12-10 15:00:00','ASISTIDA',23,23),(84,'2026-12-10 16:00:00','CONFIRMADA',24,24),(85,'2026-12-10 17:00:00','FALTO',25,25),(86,'2026-12-10 18:00:00','CONFIRMADA',26,26),(87,'2026-12-10 19:00:00','ASISTIDA',27,27),(88,'2026-12-10 20:00:00','CONFIRMADA',28,28),(89,'2026-12-10 21:00:00','CONFIRMADA',29,29),(90,'2026-12-10 22:00:00','CONFIRMADA',30,30);

INSERT INTO `ejercicio` VALUES 
(1,'Press Banca Plano','FUERZA','MEDIO','Pecho',1),(2,'Sentadilla Libre','FUERZA','ALTO','Piernas',0),(3,'Dominadas','FUERZA','ALTO','Espalda',0),(4,'Curl de Bíceps','FUERZA','BAJO','Bíceps',0),(5,'Prensa de Piernas','FUERZA','MEDIO','Piernas',1),(6,'Remo con Barra','FUERZA','MEDIO','Espalda',0),(7,'Press Militar','FUERZA','ALTO','Hombros',0),(8,'Extensiones de Tríceps','FUERZA','BAJO','Tríceps',1),(9,'Peso Muerto','FUERZA','ALTO','Espalda',0),(10,'Bicicleta Estática','CARDIOVASCULAR','BAJO','Piernas',1),(11,'Cinta de Correr','CARDIOVASCULAR','MEDIO','Piernas',1),(12,'Elíptica','CARDIOVASCULAR','BAJO','Piernas',1),(13,'Remo Cardio','CARDIOVASCULAR','MEDIO','Espalda',1),(14,'Flexibilidad Dinámica','FLEXIBILIDAD','BAJO','Cuerpo Completo',0),(15,'Estiramiento Estático','FLEXIBILIDAD','BAJO','Cuerpo Completo',0),(16,'Yoga Flow','FLEXIBILIDAD','MEDIO','Cuerpo Completo',0),(17,'Pilates','FLEXIBILIDAD','BAJO','Core',1),(18,'Burpees','FUNCIONAL','ALTO','Cuerpo Completo',0),(19,'Mountain Climbers','FUNCIONAL','MEDIO','Core',0),(20,'Skipping','CARDIOVASCULAR','MEDIO','Piernas',0),(21,'Press Inclinado','FUERZA','MEDIO','Pecho',1),(22,'Remo con Mancuerna','FUERZA','MEDIO','Espalda',0),(23,'Elevaciones Laterales','FUERZA','BAJO','Hombros',0),(24,'Extensión de Piernas','FUERZA','BAJO','Piernas',1),(25,'Curl Femoral','FUERZA','MEDIO','Piernas',1),(26,'Caminata','CARDIOVASCULAR','BAJO','Piernas',0),(27,'Trotadora','CARDIOVASCULAR','MEDIO','Piernas',1),(28,'Escaladora','CARDIOVASCULAR','ALTO','Piernas',1),(29,'Plancha Abdominal','FUNCIONAL','BAJO','Core',0),(30,'Sentadilla Búlgara','FUERZA','ALTO','Piernas',0);

INSERT INTO `rutina` VALUES 
(1,'Fuerza Principiante','Rutina básica para ganar fuerza','2025-01-20 15:00:00',30,'FUERZA',1,2),(2,'Definición Muscular','Rutina para marcar músculos','2025-02-25 19:00:00',45,'TONIFICACIÓN',1,2),(3,'Yoga Relajación','Rutina de estiramiento y relajación','2025-03-01 13:00:00',15,'MOVILIDAD',2,1),(4,'CrossFit Inferno','Rutina intensa de CrossFit','2025-03-15 21:00:00',30,'RESISTENCIA',3,10),(5,'CrossFit Avanzado','Rutina de CrossFit nivel avanzado','2025-04-20 22:00:00',45,'VOLUMEN',3,10),(6,'Pesas Intermedio','Rutina de pesas nivel intermedio','2025-05-01 14:00:00',30,'FUERZA',4,8),(7,'Spinning Resistencia','Rutina de spinning para resistencia','2025-05-10 23:00:00',20,'RESISTENCIA',5,4),(8,'Funcional Total','Rutina funcional completa','2025-05-15 12:00:00',30,'TONIFICACIÓN',6,5),(9,'Zumba Cardio','Rutina de baile cardiovascular','2025-05-21 00:00:00',15,'SALUD',7,6),(10,'Kickboxing Power','Rutina de combate y potencia','2025-05-25 13:00:00',30,'FUERZA',8,7),(11,'Pesas y Cardio','Combinación de pesas y cardio','2025-06-01 15:00:00',21,'TONIFICACIÓN',9,3),(12,'Yoga Principiante','Rutina básica de yoga','2025-06-05 11:00:00',15,'MOVILIDAD',10,9),(13,'Fuerza Avanzada','Rutina de fuerza nivel avanzado','2025-06-10 16:00:00',60,'VOLUMEN',11,2),(14,'Pesas Principiante','Rutina básica de pesas','2025-06-15 14:00:00',30,'FUERZA',12,8),(15,'CrossFit WOD','Rutina diaria de CrossFit','2025-06-20 21:00:00',30,'RESISTENCIA',13,10),(16,'Funcional Intermedio','Rutina funcional intermedia','2025-06-25 13:00:00',21,'TONIFICACIÓN',14,5),(17,'Yoga Avanzado','Rutina de yoga nivel avanzado','2025-07-01 12:00:00',30,'MOVILIDAD',15,1),(18,'Spinning Intenso','Rutina de spinning de alta intensidad','2025-07-05 23:00:00',20,'RESISTENCIA',16,4),(19,'Zumba Fit','Rutina de baile fitness','2025-07-11 00:00:00',15,'SALUD',17,6),(20,'Kickboxing Técnico','Rutina de técnica de combate','2025-07-15 13:00:00',30,'FUERZA',18,7),(21,'Fuerza Intermedia','Rutina de fuerza nivel intermedio','2025-07-20 14:00:00',30,'VOLUMEN',19,3),(22,'Yoga Integral','Rutina completa de yoga','2025-07-25 15:00:00',21,'MOVILIDAD',20,9),(23,'Pesas Avanzado Full','Rutina avanzada de pesas','2025-08-01 16:00:00',45,'FUERZA',21,8),(24,'Funcional Quema Grasa','Rutina funcional para quemar grasa','2025-08-05 17:00:00',30,'TONIFICACIÓN',22,5),(25,'CrossFit Resistencia','Rutina de resistencia en CrossFit','2025-08-10 18:00:00',30,'RESISTENCIA',23,10),(26,'Spinning Velocidad','Rutina de velocidad en spinning','2025-08-15 19:00:00',15,'SALUD',24,4),(27,'Fuerza Explosiva','Rutina de fuerza explosiva','2025-08-20 20:00:00',30,'VOLUMEN',25,2),(28,'Kickboxing Avanzado','Rutina avanzada de combate','2025-08-25 21:00:00',45,'FUERZA',26,7),(29,'Zumba Ritmo','Rutina de ritmos latinos','2025-09-01 22:00:00',15,'SALUD',27,6),(30,'Yoga Power','Rutina de yoga power','2025-09-05 13:00:00',30,'TONIFICACIÓN',28,1),(31,'Pesas Progresivo','Rutina progresiva de pesas','2025-09-10 14:00:00',60,'VOLUMEN',29,8),(32,'CrossFit Fund','Rutina de fundamentos de CrossFit','2025-09-15 15:00:00',30,'RESISTENCIA',30,3);

INSERT INTO `detalle_rutina` VALUES 
(1,3,12,40.00,60,1,1,1),(2,3,15,15.00,45,2,1,4),(3,4,10,60.00,90,1,2,1),(4,4,8,0.00,90,2,2,3),(5,2,30,0.00,30,1,3,14),(6,2,30,0.00,30,2,3,15),(7,5,15,0.00,45,1,4,18),(8,5,8,70.00,90,2,4,9),(9,5,12,80.00,90,1,5,2),(10,5,10,60.00,90,2,5,6),(11,4,10,70.00,90,1,6,1),(12,4,10,45.00,90,2,6,7),(13,3,20,0.00,30,1,7,10),(14,3,15,0.00,30,2,7,11),(15,4,15,0.00,45,1,8,18),(16,4,12,60.00,60,2,8,5),(17,3,20,0.00,30,1,9,11),(18,3,30,0.00,30,2,9,20),(19,5,10,0.00,60,1,10,18),(20,5,8,0.00,90,2,10,3),(21,3,12,50.00,60,1,11,1),(22,3,15,20.00,45,2,11,4),(23,2,30,0.00,30,1,12,14),(24,2,30,0.00,30,2,12,16),(25,5,12,100.00,120,1,13,2),(26,5,8,90.00,120,2,13,9),(27,3,10,30.00,60,1,14,1),(28,3,10,15.00,45,2,14,8),(29,4,15,0.00,45,1,15,18),(30,4,10,70.00,90,2,15,2),(31,4,12,50.00,60,1,16,5),(32,4,15,0.00,45,2,16,19),(33,3,30,0.00,30,1,17,16),(34,3,30,0.00,30,2,17,14),(35,4,25,0.00,30,1,18,10),(36,4,20,0.00,30,2,18,12),(37,3,20,0.00,30,1,19,11),(38,3,30,0.00,30,2,19,20),(39,4,10,0.00,90,1,20,3),(40,4,10,35.00,90,2,20,7),(41,4,12,50.00,60,1,21,6),(42,4,10,70.00,90,2,21,2),(43,3,30,0.00,30,1,22,15),(44,3,30,0.00,30,2,22,16),(45,5,6,85.00,120,1,23,9),(46,5,8,50.00,90,2,23,7),(47,4,20,0.00,45,1,24,18),(48,4,25,0.00,45,2,24,19),(49,4,12,0.00,60,1,25,3),(50,4,10,55.00,60,2,25,6),(51,3,30,0.00,30,1,26,10),(52,3,25,0.00,30,2,26,11),(53,5,8,90.00,90,1,27,2),(54,5,10,100.00,90,2,27,5),(55,5,12,0.00,60,1,28,18),(56,5,6,80.00,120,2,28,9),(57,3,35,0.00,30,1,29,20),(58,3,25,0.00,30,2,29,11),(59,3,30,0.00,30,1,30,14),(60,3,30,0.00,30,2,30,16);

-- ---------------------------------------------------------------------
-- 3. FUNCIONES, TRIGGERS Y PROCEDIMIENTOS (PL/SQL)
-- ---------------------------------------------------------------------

DELIMITER $$

-- FUNCIONES
CREATE DEFINER=`root`@`localhost` FUNCTION `FN_cupos_disponibles`(p_id_horario INT) RETURNS int
    DETERMINISTIC
BEGIN
    DECLARE v_cupos INT;
    SELECT Cupos_Disponibles INTO v_cupos FROM horario_clase WHERE ID_Horario = p_id_horario;
    RETURN IFNULL(v_cupos, 0); 
END $$

CREATE DEFINER=`root`@`localhost` FUNCTION `FN_tiene_membresia_activa`(p_id_cliente INT) RETURNS tinyint(1)
    DETERMINISTIC
BEGIN
    DECLARE v_conteo INT;
    SELECT COUNT(*) INTO v_conteo FROM membresia WHERE Cliente_ID_Cliente = p_id_cliente AND Estado_Membresia = 'ACTIVA';
    IF v_conteo > 0 THEN RETURN TRUE; ELSE RETURN FALSE; END IF;
END $$

CREATE DEFINER=`root`@`localhost` FUNCTION `FN_total_pagado_cliente`(p_id_cliente INT, p_fecha_inicio DATE, p_fecha_fin DATE) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE v_total DECIMAL(10,2);
    SELECT IFNULL(SUM(p.Monto), 0) INTO v_total
    FROM pago p
    INNER JOIN membresia m ON p.Membresia_ID_Membresia = m.ID_Membresia
    WHERE m.Cliente_ID_Cliente = p_id_cliente AND DATE(p.Fecha_Pago) BETWEEN p_fecha_inicio AND p_fecha_fin;
    RETURN v_total;
END $$

-- TRIGGERS
CREATE DEFINER=`root`@`localhost` TRIGGER `TR_calcular_horario_completo` BEFORE INSERT ON `horario_clase` FOR EACH ROW BEGIN
    DECLARE v_duracion_minutos INT;
    DECLARE v_capacidad_maxima INT;
    SELECT Duracion_Minutos, Capacidad_Maxima INTO v_duracion_minutos, v_capacidad_maxima FROM clase_grupal WHERE ID_Clase = NEW.Clase_Grupal_ID_Clase;
    SET NEW.Hora_Fin = ADDTIME(NEW.Hora_Inicio, SEC_TO_TIME(v_duracion_minutos * 60));
    IF NEW.Cupos_Disponibles IS NULL THEN SET NEW.Cupos_Disponibles = v_capacidad_maxima; END IF;
END $$

CREATE DEFINER=`root`@`localhost` TRIGGER `TR_validar_horario_entrenador` BEFORE INSERT ON `horario_clase` FOR EACH ROW BEGIN
    DECLARE v_id_entrenador INT;
    DECLARE v_conflictos INT;
    SELECT Entrenador_ID_Entrenador INTO v_id_entrenador FROM clase_grupal WHERE ID_Clase = NEW.Clase_Grupal_ID_Clase;
    SELECT COUNT(*) INTO v_conflictos FROM horario_clase h INNER JOIN clase_grupal c ON h.Clase_Grupal_ID_Clase = c.ID_Clase
    WHERE c.Entrenador_ID_Entrenador = v_id_entrenador AND h.Dia_Semana = NEW.Dia_Semana AND (NEW.Hora_Inicio < h.Hora_Fin AND NEW.Hora_Fin > h.Hora_Inicio);
    IF v_conflictos > 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ERROR: El entrenador ya tiene una clase asignada en ese horario.'; END IF;
END $$

CREATE DEFINER=`root`@`localhost` TRIGGER `TR_validar_inscripcion_auto` BEFORE INSERT ON `inscripcion_clase` FOR EACH ROW BEGIN
    DECLARE v_membresia_activa INT;
    DECLARE v_cupos INT;
    SELECT COUNT(*) INTO v_membresia_activa FROM membresia WHERE Cliente_ID_Cliente = NEW.Cliente_ID_Cliente AND Estado_Membresia = 'ACTIVA' AND Fecha_Fin >= CURDATE();
    IF v_membresia_activa = 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ERROR: El cliente no tiene una membresía activa.'; END IF;
    SELECT Cupos_Disponibles INTO v_cupos FROM horario_clase WHERE ID_Horario = NEW.Horario_Clase_ID_Horario;
    IF v_cupos <= 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ERROR: No hay cupos disponibles.';
    ELSE UPDATE horario_clase SET Cupos_Disponibles = Cupos_Disponibles - 1 WHERE ID_Horario = NEW.Horario_Clase_ID_Horario; END IF;
END $$

CREATE DEFINER=`root`@`localhost` TRIGGER `TR_devolver_cupo` AFTER DELETE ON `inscripcion_clase` FOR EACH ROW BEGIN
    UPDATE horario_clase SET Cupos_Disponibles = Cupos_Disponibles + 1 WHERE ID_Horario = OLD.Horario_Clase_ID_Horario;
END $$

CREATE DEFINER=`root`@`localhost` TRIGGER `TR_gestionar_membresia` BEFORE INSERT ON `membresia` FOR EACH ROW BEGIN
    DECLARE v_duracion_dias INT;
    SELECT Duracion_Dias INTO v_duracion_dias FROM plan_gimnasio WHERE ID_Plan = NEW.Plan_Gimnasio_ID_Plan; 
    SET NEW.Fecha_Fin = DATE_ADD(NEW.Fecha_Inicio, INTERVAL v_duracion_dias DAY);
    IF NEW.Estado_Membresia NOT IN ('CANCELADA', 'SUSPENDIDA') THEN
        IF NEW.Fecha_Fin < CURDATE() THEN SET NEW.Estado_Membresia = 'VENCIDA'; ELSE SET NEW.Estado_Membresia = 'ACTIVA'; END IF;
    END IF;
END $$

CREATE DEFINER=`root`@`localhost` TRIGGER `TR_validar_membresia_unica` BEFORE INSERT ON `membresia` FOR EACH ROW BEGIN
    IF FN_tiene_membresia_activa(NEW.Cliente_ID_Cliente) = TRUE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ERROR: El cliente ya tiene una membresía activa.';
    END IF;
END $$

-- PROCEDIMIENTOS
CREATE DEFINER=`root`@`localhost` PROCEDURE `SP_inscribir_cliente`(IN p_id_cliente INT, IN p_id_horario INT)
BEGIN
    INSERT INTO inscripcion_clase (Cliente_ID_Cliente, Horario_Clase_ID_Horario, Fecha_Inscripcion, Estado_Inscripcion)
    VALUES (p_id_cliente, p_id_horario, NOW(), 'CONFIRMADA');
END $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `SP_actualizar_membresias_vencidas`(OUT p_resumen TEXT)
BEGIN
    DECLARE v_fin INT DEFAULT 0;
    DECLARE v_total INT DEFAULT 0;
    DECLARE v_id INT;
    DECLARE v_nombre VARCHAR(100);
    DECLARE v_lista TEXT DEFAULT '';
    DECLARE cur_vencidas CURSOR FOR
        SELECT m.ID_Membresia, CONCAT(p.Nombres, ' ', p.Apellidos)
        FROM membresia m
        JOIN cliente c ON m.Cliente_ID_Cliente = c.ID_Cliente
        JOIN persona p ON c.Persona_ID_Persona = p.ID_Persona
        WHERE m.Estado_Membresia = 'ACTIVA' AND m.Fecha_Fin < CURDATE();
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1;

    OPEN cur_vencidas;
    recorrer: LOOP
        FETCH cur_vencidas INTO v_id, v_nombre;
        IF v_fin = 1 THEN LEAVE recorrer; END IF;
        UPDATE membresia SET Estado_Membresia = 'VENCIDA' WHERE ID_Membresia = v_id;
        SET v_total = v_total + 1;
        SET v_lista = CONCAT(v_lista, '\n - ', v_nombre, ' (membresía ', v_id, ')');
    END LOOP;
    CLOSE cur_vencidas;
    SET p_resumen = CONCAT('Membresías actualizadas a VENCIDA: ', v_total, v_lista);
END $$

CREATE DEFINER=`root`@`localhost` PROCEDURE `SP_reporte_ocupacion`()
BEGIN
    DROP TEMPORARY TABLE IF EXISTS tmp_ocupacion;
    CREATE TEMPORARY TABLE tmp_ocupacion AS
        SELECT cg.Nombre_Clase, h.ID_Horario, h.Dia_Semana, h.Hora_Inicio, cg.Capacidad_Maxima,
               cg.Capacidad_Maxima - h.Cupos_Disponibles AS Inscritos
        FROM horario_clase h
        JOIN clase_grupal cg ON h.Clase_Grupal_ID_Clase = cg.ID_Clase;
    SELECT Nombre_Clase, ID_Horario, Dia_Semana, Hora_Inicio, Inscritos, Capacidad_Maxima,
           CONCAT(ROUND(Inscritos * 100 / Capacidad_Maxima, 1), ' %') AS Ocupacion
    FROM tmp_ocupacion ORDER BY Inscritos DESC;
    DROP TEMPORARY TABLE tmp_ocupacion;
END $$

DELIMITER ;

-- ---------------------------------------------------------------------
-- 4. SEGURIDAD: ROLES Y USUARIOS
-- ---------------------------------------------------------------------

CREATE ROLE IF NOT EXISTS 'rol_admin', 'rol_recepcion', 'rol_entrenador', 'rol_consulta';

-- Permisos Rol Admin
GRANT SELECT, INSERT, UPDATE, DELETE ON gimnasio.* TO 'rol_admin';

-- Permisos Rol Recepcion (Corregido: Tabla por tabla)
GRANT SELECT, INSERT, UPDATE ON gimnasio.persona TO 'rol_recepcion';
GRANT SELECT, INSERT, UPDATE ON gimnasio.cliente TO 'rol_recepcion';
GRANT SELECT, INSERT, UPDATE ON gimnasio.membresia TO 'rol_recepcion';
GRANT SELECT, INSERT ON gimnasio.pago TO 'rol_recepcion';
GRANT SELECT, INSERT, UPDATE ON gimnasio.inscripcion_clase TO 'rol_recepcion';

GRANT SELECT ON gimnasio.plan_gimnasio TO 'rol_recepcion';
GRANT SELECT ON gimnasio.clase_grupal TO 'rol_recepcion';
GRANT SELECT ON gimnasio.horario_clase TO 'rol_recepcion';
GRANT SELECT ON gimnasio.entrenador TO 'rol_recepcion';
GRANT SELECT ON gimnasio.rutina TO 'rol_recepcion';
GRANT SELECT ON gimnasio.detalle_rutina TO 'rol_recepcion';
GRANT SELECT ON gimnasio.ejercicio TO 'rol_recepcion';

-- Permisos Rol Entrenador (Corregido: Tabla por tabla)
GRANT SELECT, INSERT, UPDATE ON gimnasio.rutina TO 'rol_entrenador';
GRANT SELECT, INSERT, UPDATE ON gimnasio.detalle_rutina TO 'rol_entrenador';
GRANT SELECT, INSERT, UPDATE ON gimnasio.clase_grupal TO 'rol_entrenador';
GRANT SELECT, INSERT, UPDATE ON gimnasio.horario_clase TO 'rol_entrenador';

GRANT SELECT ON gimnasio.persona TO 'rol_entrenador';
GRANT SELECT ON gimnasio.cliente TO 'rol_entrenador';
GRANT SELECT ON gimnasio.membresia TO 'rol_entrenador';
GRANT SELECT ON gimnasio.plan_gimnasio TO 'rol_entrenador';
GRANT SELECT ON gimnasio.ejercicio TO 'rol_entrenador';
GRANT SELECT ON gimnasio.entrenador TO 'rol_entrenador';
GRANT SELECT ON gimnasio.inscripcion_clase TO 'rol_entrenador';

-- Permisos Rol Consulta
GRANT SELECT ON gimnasio.* TO 'rol_consulta';

-- Creacion de Usuarios
CREATE USER IF NOT EXISTS 'admin_gym'@'localhost' IDENTIFIED BY 'Admin#2026';
CREATE USER IF NOT EXISTS 'recepcion1'@'localhost' IDENTIFIED BY 'Recep#2026';
CREATE USER IF NOT EXISTS 'entrenador1'@'localhost' IDENTIFIED BY 'Entren#2026';
CREATE USER IF NOT EXISTS 'consulta1'@'localhost' IDENTIFIED BY 'Consul#2026';
CREATE USER IF NOT EXISTS 'app_web'@'localhost' IDENTIFIED BY 'AppWeb#2026';

-- Asignacion de Roles
GRANT 'rol_admin' TO 'admin_gym'@'localhost';
GRANT 'rol_recepcion' TO 'recepcion1'@'localhost';
GRANT 'rol_entrenador' TO 'entrenador1'@'localhost';
GRANT 'rol_consulta' TO 'consulta1'@'localhost';

-- Permisos App Web
GRANT SELECT, INSERT, UPDATE, DELETE ON gimnasio.* TO 'app_web'@'localhost';

-- Activacion de roles por defecto
SET DEFAULT ROLE 'rol_admin' TO 'admin_gym'@'localhost';
SET DEFAULT ROLE 'rol_recepcion' TO 'recepcion1'@'localhost';
SET DEFAULT ROLE 'rol_entrenador' TO 'entrenador1'@'localhost';
SET DEFAULT ROLE 'rol_consulta' TO 'consulta1'@'localhost';

FLUSH PRIVILEGES;

SET FOREIGN_KEY_CHECKS = 1;