
# 001: Shared uv Environment for Quality Checks

| Field | Details |
|---|---|
| Status | Accepted |
| Date | 2026-12-14 |

## Context

Pre-commit can manage isolated hook environments or reuse the
project's existing uv managed development environment.

Independent hook environments introduce redundant dependencies
and require tool versions to be maintained separately from uv.lock.

## Decision

Use a shared uv managed development environment for all local
quality checks, with the Makefile as the central command interface.

All development tools execute through `uv run --locked`.

Checks are separated by execution stage:

- Pre-commit: Ruff linting with autofix and formatting.
- Pre-push: mypy type checking and pytest.
- CI: all quality checks, executed as separate steps.
