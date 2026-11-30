

ALTER TABLE `atributo`
  ADD COLUMN IF NOT EXISTS `gridfsBucket` varchar(255) DEFAULT NULL;
