CREATE TABLE IF NOT EXISTS `actions` (
  `id` CHAR(36) NOT NULL PRIMARY KEY COMMENT "ID",
  `service_id` CHAR(36) NOT NULL COMMENT "サービスID",
  `name` VARCHAR(255) NOT NULL COMMENT "アクション名",
  `http_method` VARCHAR(255) NOT NULL COMMENT "HTTPメソッド",
  `path` VARCHAR(255) NOT NULL COMMENT "パス",
  `created_at` DATETIME (6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT "作成日時",
  `updated_at` DATETIME (6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT "更新日時",
  `deleted_at` DATETIME (6) COMMENT "削除日時",
  CONSTRAINT `fk_actions_service_id` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`),
  UNIQUE `uq_actions_service_id_name` (`service_id`, `name`),
  UNIQUE `uq_actions_service_id_http_method_path` (`service_id`, `http_method`, `path`),
  INDEX `idx_actions_name` (`name`)
);
