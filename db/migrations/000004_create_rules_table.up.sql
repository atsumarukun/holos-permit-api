CREATE TABLE IF NOT EXISTS `rules` (
  `id` CHAR(36) NOT NULL PRIMARY KEY COMMENT "ID",
  `policy_id` CHAR(36) NOT NULL COMMENT "ポリシーID",
  `service_id` CHAR(36) NOT NULL COMMENT "サービスID",
  `actions` JSON NOT NULL COMMENT "アクション",
  `resources` JSON NOT NULL COMMENT "リソース",
  `created_at` DATETIME (6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT "作成日時",
  `updated_at` DATETIME (6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT "更新日時",
  `deleted_at` DATETIME (6) COMMENT "削除日時",
  CONSTRAINT `fk_rules_policy_id` FOREIGN KEY (`policy_id`) REFERENCES `policies` (`id`),
  CONSTRAINT `fk_rules_service_id` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`),
  INDEX `idx_rules_policy_id` (`policy_id`),
  INDEX `idx_rules_service_id` (`service_id`)
);
