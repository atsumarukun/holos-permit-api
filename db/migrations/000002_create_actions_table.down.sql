ALTER TABLE `actions`
DROP INDEX `idx_actions_name`,
DROP INDEX `uq_actions_service_id_http_method_path`,
DROP INDEX `uq_actions_service_id_name`,
DROP FOREIGN KEY `fk_actions_service_id`;

DROP TABLE IF EXISTS `actions`;
