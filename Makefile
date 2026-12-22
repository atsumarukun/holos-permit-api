.DEFAULT_GOAL := help

steps ?= 1

.PHONY: help
help: ## コマンド一覧を表示する.
	@grep -E '^[a-zA-Z_/-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-15s %s\n", $$1, $$2}'

.PHONY: migrate/create
migrate/create: ## マイグレーションファイルを作成する.（name=<file_name>）
	@migrate create -ext sql -dir db/migrations -seq $(name)

.PHONY: migrate/up
migrate/up: ## マイグレーションを適用する.
	@migrate -path db/migrations -database "mysql://$(DATABASE_USER):$(DATABASE_PASSWORD)@tcp($(DATABASE_HOST):$(DATABASE_PORT))/$(DATABASE_NAME)" up

.PHONY: migrate/down
migrate/down: ## マイグレーションをロールバックする.（steps=<N|all>）
	@migrate -path db/migrations -database "mysql://$(DATABASE_USER):$(DATABASE_PASSWORD)@tcp($(DATABASE_HOST):$(DATABASE_PORT))/$(DATABASE_NAME)" down $(if $(filter all,$(steps)),-all,$(steps))

.PHONY: generate
generate: ## 生成処理を実行する.
	@go generate ./...

.PHONY: lint
lint: ## Lintを実行する.
	@golangci-lint run ./...

.PHONY: test
test: ## テストを実行する.
	@go test ./...
