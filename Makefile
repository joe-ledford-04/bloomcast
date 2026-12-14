.PHONY: lint typecheck test format check

lint:
	uv run --locked ruff check . 
	uv run --locked ruff format --check . 

typecheck:
	uv run --locked mypy src/

test:
	uv run --locked pytest

format:
	uv run --locked ruff check --fix .
	uv run --locked ruff format . 

check: lint typecheck test

