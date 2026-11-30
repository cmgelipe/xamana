

CREATE TABLE IF NOT EXISTS `sitio_conexion` (
  `direccion` varchar(255) NOT NULL,
  `puerto` varchar(255) DEFAULT NULL,
  `basedatos` varchar(255) DEFAULT NULL,
  `gestor` varchar(2) DEFAULT NULL,
  `usuario` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`direccion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
