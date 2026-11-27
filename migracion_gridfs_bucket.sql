-- Migración: columna gridfsBucket en `atributo`, para registrar qué
-- bucket GridFS referencia un atributo multimedia (p.ej. "fs" para
-- PixelData en pancreas_ct_tcia).
--
-- Es puramente ADITIVA: agrega una columna con DEFAULT NULL a una tabla
-- existente, no toca filas ni otras tablas. Se puede ejecutar sobre la
-- base de datos de XAMANA en producción sin perder datos ni tiempo
-- fuera de servicio.
--
-- Uso:
--   mysql -u <usuario_admin> -p xamana < migracion_gridfs_bucket.sql

ALTER TABLE `atributo`
  ADD COLUMN IF NOT EXISTS `gridfsBucket` varchar(255) DEFAULT NULL;
