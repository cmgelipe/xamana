-- Migración: tres columnas que el código Java ya esperaba desde antes de
-- la fase 2 (insert/update sobre ellas) pero que nunca existieron ni en
-- la base real ni en el propio xamana.sql:
--   - fragmento.isCBIR   (el código la inserta en cada fragmento creado)
--   - atributo.pk        (el código la inserta en cada atributo guardado)
--   - tabla.ndesempenio  (fragmentarVertical hace UPDATE sobre ella)
--
-- Es puramente ADITIVA: agrega columnas con DEFAULT a tablas existentes,
-- no toca filas. Se puede ejecutar sobre la base de datos de XAMANA en
-- producción sin perder datos ni tiempo fuera de servicio.
--
-- Uso:
--   mysql -u <usuario_admin> -p xamana < migracion_fase4_columnas.sql

ALTER TABLE `fragmento`
  ADD COLUMN IF NOT EXISTS `isCBIR` tinyint(1) DEFAULT 0;

ALTER TABLE `atributo`
  ADD COLUMN IF NOT EXISTS `pk` tinyint(1) DEFAULT 0;

ALTER TABLE `tabla`
  ADD COLUMN IF NOT EXISTS `ndesempenio` decimal(10,2) DEFAULT NULL;
