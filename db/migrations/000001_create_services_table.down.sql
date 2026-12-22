ALTER TABLE `services`
DROP INDEX `uq_services_host`,
DROP INDEX `uq_services_name`;

DROP TABLE IF EXISTS `services`;
