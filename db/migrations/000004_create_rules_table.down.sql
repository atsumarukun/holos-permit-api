ALTER TABLE `rules`
DROP INDEX `idx_rules_service_id`,
DROP INDEX `idx_rules_policy_id`,
DROP FOREIGN KEY `fk_rules_service_id`,
DROP FOREIGN KEY `fk_rules_policy_id`;

DROP TABLE IF EXISTS `rules`;
