.DEFAULT_GOAL := help
COMPOSE := docker compose

help:            ## Показать список команд
	@echo Available commands:
	@echo   up     - start environment
	@echo   down   - stop (keep data)
	@echo   reset  - stop and delete data
	@echo   ps     - container status
	@echo   logs   - logs
	@echo   psql   - PostgreSQL console

up:              ## Поднять окружение
	$(COMPOSE) up -d

down:            ## Остановить (данные сохраняются)
	$(COMPOSE) down

reset:           ## Остановить и УДАЛИТЬ все данные (volume)
	$(COMPOSE) down -v

ps:              ## Статус контейнеров
	$(COMPOSE) ps

logs:            ## Логи всех сервисов
	$(COMPOSE) logs -f --tail=100

psql:            ## Консоль PostgreSQL (superuser)
	$(COMPOSE) exec postgres psql -U postgres -d postgres

.PHONY: help up down reset ps logs psql
