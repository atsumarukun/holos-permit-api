# テーブル設計書

## 1. 概要

### 1.1. 目的

本設計書は、アクセス権限サービスで使用するデータベースのテーブル構成を定義する.

### 1.2. テーブル一覧

| テーブル名 | 役割 |
| ----- | ----- |
| services | サービスマスタ |
| actions | アクションマスタ |
| rules | ルール情報 |
| policies | ポリシー情報 |
| agents | エージェント情報 |
| policy_assignments | エージェントへのポリシー割り当て情報 |
| credentials | 認証情報 |

### 1.3. ER図

```mermaid
erDiagram
  services {
    CHAR id PK
    VARCHAR name
    VARCHAR host
  }

  actions {
    CHAR id PK
    CHAR service_id FK
    VARCHAR name
    VARCHAR http_method
    VARCHAR path
  }

  rules {
    CHAR id PK
    CHAR policy_id FK
    CHAR service_id FK
    JSON actions
    JSON resources
  }

  policies {
    CHAR id PK
    CHAR account_id
    VARCHAR name
  }

  agents {
    CHAR id PK
    CHAR account_id
    VARCHAR name
  }

  policy_assignments {
    CHAR id PK
    CHAR agent_id FK
    CHAR policy_id FK
  }

  credentials {
    CHAR id PK
    CHAR agent_id FK
    CHAR token
  }

  services ||--|{ actions: ""
  services ||--o{ rules: ""
  policies ||--o{ rules: ""
  policies ||--o{ policy_assignments: ""
  agents ||--o{ policy_assignments: ""
  agents ||--o| credentials: ""
```

## 2. テーブル定義

### 2.1. services

| カラム名 | データ型 | NOT NULL | 既定値 | 制約 | 説明 |
| ----- | ----- | :-----: | -----| ----- | ----- |
| id | CHAR(36) | ○ | - | PK | ID |
| name | VARCHAR(255) | ○ | - | - | サービス名 |
| host | VARCHAR(255) | ○ | - | - | ホスト |
| created_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6) | - | 作成日時 |
| updated_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6)<br />ON UPDATE CURRENT_TIMESTAMP(6) | - | 更新日時 |
| deleted_at | DATETIME(6) | - | - | - | 削除日時 |

**インデックス**

| キー | インデックス名 | カラム名 |
| ----- | ----- | ----- |
| PK | - | id |
| UQ | uq_services_name | name |
| UQ | uq_services_host | host |

### 2.2. actions

| カラム名 | データ型 | NOT NULL | 既定値 | 制約 | 説明 |
| ----- | ----- | :-----: | -----| ----- | ----- |
| id | CHAR(36) | ○ | - | PK | ID |
| service_id | CHAR(36) | ○ | - | FK | サービスID |
| name | VARCHAR(255) | ○ | - | - | アクション名 |
| http_method | VARCHAR(255) | ○ | - | - | HTTPメソッド |
| path | VARCHAR(255) | ○ | - | - | パス |
| created_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6) | - | 作成日時 |
| updated_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6)<br />ON UPDATE CURRENT_TIMESTAMP(6) | - | 更新日時 |
| deleted_at | DATETIME(6) | - | - | - | 削除日時 |

**インデックス**

| キー | インデックス名 | カラム名 |
| ----- | ----- | ----- |
| PK | - | id |
| UQ | uq_actions_service_id_name | service_id, name |
| UQ | uq_actions_service_id_http_method_path | service_id, http_method, path |
| IDX | idx_actions_name | name |

**外部制約**

| 制約名 | カラム名 |
| ----- | ----- |
| fk_actions_service_id | service_id |

### 2.3. rules

| カラム名 | データ型 | NOT NULL | 既定値 | 制約 | 説明 |
| ----- | ----- | :-----: | -----| ----- | ----- |
| id | CHAR(36) | ○ | - | PK | ID |
| policy_id | CHAR(36) | ○ | - | FK | ポリシーID |
| service_id | CHAR(36) | ○ | - | FK | サービスID |
| actions | JSON | ○ | - | - | アクション |
| resources | JSON | ○ | - | - | リソース |
| created_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6) | - | 作成日時 |
| updated_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6)<br />ON UPDATE CURRENT_TIMESTAMP(6) | - | 更新日時 |
| deleted_at | DATETIME(6) | - | - | - | 削除日時 |

**インデックス**

| キー | インデックス名 | カラム名 |
| ----- | ----- | ----- |
| PK | - | id |
| IDX | idx_rules_policy_id | policy_id |
| IDX | idx_rules_service_id | service_id |

**外部制約**

| 制約名 | カラム名 |
| ----- | ----- |
| fk_rules_policy_id | policy_id |
| fk_rules_service_id | service_id |

### 2.4. policies

| カラム名 | データ型 | NOT NULL | 既定値 | 制約 | 説明 |
| ----- | ----- | :-----: | -----| ----- | ----- |
| id | CHAR(36) | ○ | - | PK | ID |
| account_id | CHAR(36) | ○ | - | - | アカウントID |
| name | VARCHAR(255) | ○ | - | - | ポリシー名 |
| created_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6) | - | 作成日時 |
| updated_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6)<br />ON UPDATE CURRENT_TIMESTAMP(6) | - | 更新日時 |
| deleted_at | DATETIME(6) | - | - | - | 削除日時 |

**インデックス**

| キー | インデックス名 | カラム名 |
| ----- | ----- | ----- |
| PK | - | id |
| IDX | idx_policies_account_id | account_id |


### 2.5. agents

| カラム名 | データ型 | NOT NULL | 既定値 | 制約 | 説明 |
| ----- | ----- | :-----: | -----| ----- | ----- |
| id | CHAR(36) | ○ | - | PK | ID |
| account_id | CHAR(36) | ○ | - | - | アカウントID |
| name | VARCHAR(255) | ○ | - | - | エージェント名 |
| created_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6) | - | 作成日時 |
| updated_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6)<br />ON UPDATE CURRENT_TIMESTAMP(6) | - | 更新日時 |
| deleted_at | DATETIME(6) | - | - | - | 削除日時 |

**インデックス**

| キー | インデックス名 | カラム名 |
| ----- | ----- | ----- |
| PK | - | id |
| IDX | idx_agents_account_id | account_id |

### 2.6. policy_assignments

| カラム名 | データ型 | NOT NULL | 既定値 | 制約 | 説明 |
| ----- | ----- | :-----: | -----| ----- | ----- |
| id | CHAR(36) | ○ | - | PK | ID |
| agent_id | CHAR(36) | ○ | - | FK | エージェントID |
| policy_id | CHAR(36) | ○ | - | FK | ポリシーID |
| created_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6) | - | 作成日時 |
| updated_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6)<br />ON UPDATE CURRENT_TIMESTAMP(6) | - | 更新日時 |

**インデックス**

| キー | インデックス名 | カラム名 |
| ----- | ----- | ----- |
| PK | - | id |
| UQ | uq_policy_assignments_agent_id_policy_id | agent_id, policy_id |
| IDX | idx_policy_assignments_policy_id | policy_id |

**外部制約**

| 制約名 | カラム名 |
| ----- | ----- |
| fk_policy_assignments_agent_id | agent_id |
| fk_policy_assignments_policy_id | policy_id |

### 2.7. credentials

| カラム名 | データ型 | NOT NULL | 既定値 | 制約 | 説明 |
| ----- | ----- | :-----: | -----| ----- | ----- |
| id | CHAR(36) | ○ | - | PK | ID |
| agent_id | CHAR(36) | ○ | - | FK, UQ | エージェントID |
| token | CHAR(60) | ○ | - | UQ | トークン |
| created_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6) | - | 作成日時 |
| updated_at | DATETIME(6) | ○ | CURRENT_TIMESTAMP(6)<br />ON UPDATE CURRENT_TIMESTAMP(6) | - | 更新日時 |

**インデックス**

| キー | インデックス名 | カラム名 |
| ----- | ----- | ----- |
| PK | - | id |
| UQ | uq_credentials_agent_id | agent_id |
| UQ | uq_credentials_token | token |

**外部制約**

| 制約名 | カラム名 |
| ----- | ----- |
| fk_credentials_agent_id | agent_id |

---

**最終更新日**: 2026/12/17
