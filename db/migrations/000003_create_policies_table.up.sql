CREATE TABLE IF NOT EXISTS `policies` (
  `id` CHAR(36) NOT NULL PRIMARY KEY COMMENT "ID",
  `account_id` CHAR(36) NOT NULL COMMENT "アカウントID",
  `name` VARCHAR(255) NOT NULL COMMENT "ポリシー名",
  `created_at` DATETIME (6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT "作成日時",
  `updated_at` DATETIME (6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT "更新日時",
  `deleted_at` DATETIME (6) COMMENT "削除日時",
  INDEX `idx_policies_account_id` (`account_id`)
);
