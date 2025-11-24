# justfile

set dotenv-load := true

# List available commands
default:
    @just --list

# ------------------------------------------------------------------------------
# DEVELOPMENT
# ------------------------------------------------------------------------------

dev:
    uv run python manage.py runserver

startapp app_name:
    uv run python manage.py startapp {{app_name}}

createsuperuser:
    uv run python manage.py createsuperuser

makemigrations:
    uv run python manage.py makemigrations

sqlmigrate app_name migration_name:
    uv run python manage.py sqlmigrate {{app_name}} {{migration_name}}

migrate:
    uv run python manage.py migrate

shell:
    uv run python manage.py shell

dbshell:
    uv run python manage.py dbshell

# ------------------------------------------------------------------------------
# QUALITY & TESTING
# ------------------------------------------------------------------------------

format:
    uv run ruff format .
    uv run djlint . --reformat

lint:
    uv run ruff check . --fix
    uv run djlint . --lint

type:
    uv run mypy .

test:
    uv run pytest

check: lint type test

# ------------------------------------------------------------------------------
# MAINTENANCE
# ------------------------------------------------------------------------------

update:
    uv lock --upgrade
    uv sync