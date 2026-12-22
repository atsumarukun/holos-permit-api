CREATE TABLE IF NOT EXISTS `services` (
  `id` CHAR(36) NOT NULL PRIMARY KEY COMMENT "ID",
  `name` VARCHAR(255) NOT NULL COMMENT "サービス名",
  `host` VARCHAR(255) NOT NULL COMMENT "ホスト",
  `created_at` DATETIME (6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT "作成日時",
  `updated_at` DATETIME (6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT "更新日時",
  `deleted_at` DATETIME (6) COMMENT "削除日時",
  UNIQUE `uq_services_name` (`name`),
  UNIQUE `uq_services_host` (`host`)
);
