-- Fase 10b: ampliar las columnas de costo/desempeño de fragmento y tabla
-- para que soporten los costos reales de fragmentos grandes (p.ej. PixelData
-- de pancreas_ct_tcia: 249097428.00, que desbordaba decimal(10,2), máximo
-- 99999999.99).
ALTER TABLE `fragmento` MODIFY COLUMN `ndesempenio` DECIMAL(20,2) DEFAULT NULL;
ALTER TABLE `tabla` MODIFY COLUMN `ndesempenio` DECIMAL(20,2) DEFAULT NULL;
