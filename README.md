# Parallax

Веб-платформа для любителей космоса: загружаешь снимок галактики — получаешь её тип
от ML-модели, а все свои предсказания видишь в истории.

Учебный проект, который строится по правилам продакшена: микросервисы,
контейнеры, изоляция данных, наблюдаемость, тесты и код-ревью.

## Статус

MVP в разработке. Этапы и критерии приёмки — в
[`docs/architecture.md`](docs/architecture.md#19-план-работ).

| Этап | Что | Статус |
|---|---|---|
| M0 | Фундамент: compose, Traefik, PostgreSQL | ✅ |
| M1 | `shared/` + сервис `auth` | ⬜ |
| M2 | Сервис `predictions` (стаб модели) | ⬜ |
| M3 | Реальная модель, метрики, e2e | ⬜ |

## Архитектура

```
Интернет → Traefik :80 → ┬→ auth        → parallax_auth        (PostgreSQL)
                         └→ predictions → parallax_predictions (PostgreSQL, + PyTorch)
```

- `Traefik` — единая точка входа, роутинг по `PathPrefix`.
- `auth` — регистрация, логин, выдача и проверка JWT.
- `predictions` — инференс модели и история предсказаний.
- У каждого сервиса своя база и своя роль PostgreSQL; чужие данные недоступны.
- Картинки в MVP не хранятся — только метаданные предсказаний.

Подробности, контракты API, формат ошибок и правила — в
[`docs/architecture.md`](docs/architecture.md).

## Стек

Python 3.12 · FastAPI · SQLAlchemy 2 (async) + asyncpg · Alembic · PostgreSQL 16 ·
PyTorch (CPU) · Traefik v3 · Docker Compose · uv · ruff · mypy · pytest

## Быстрый старт

> Актуальные команды появятся после этапа M0.

```bash
cp .env.example .env        # вписать секреты
make up                     # поднять окружение
```

> Актуальные команды появятся после этапа M1.

```bash
make migrate                # применить миграции
make test                   # тесты
make lint                   # ruff + mypy
```

После старта:

- Swagger UI auth: <http://localhost/api/v1/auth/docs>
- Swagger UI predictions: <http://localhost/api/v1/predictions/docs>
- Traefik dashboard: <http://localhost:8080>

Сценарий проверки: `register` → `login` → кнопка **Authorize** (вставить токен) →
`POST /api/v1/predictions` → `GET /api/v1/predictions`.

## Разработка

- Ветка на задачу, PR в `main`, ревью перед мержем.
- Conventional Commits, атомарные коммиты.
- Секреты только в `.env` (в git не попадает), в репозитории — `.env.example`.
- Схема БД меняется только миграциями Alembic.

## Документация

- [`docs/architecture.md`](docs/architecture.md) — архитектура, контракты, план работ.
