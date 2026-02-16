MAKEFILE_PATH := $(firstword $(MAKEFILE_LIST))

.PHONY: $(shell cat ${MAKEFILE_PATH} | grep -E '^\S+:' | tail -n +2 | cut -d':' -f1 | paste -sd' ' -)

help:
	@echo "Makefile rules:"
	@cat ${MAKEFILE_PATH} | grep -E '^\S+:' | tail -n +3

build:
	uv build

upload:
	uv publish --username "${PYPI_USER}" --password "${PYPI_PASSWORD}"

clean:
	rm -rf dist/ .ruff_cache/ .mypy_cache/ .pytest_cache/ .coverage .tox
	find src/ -name "__pycache__" | xargs rm -r

# Linters

lint: ruff mypy

ruff:
	uv run ruff check --fix ./src
	uv run ruff format ./src

mypy:
	uv run mypy ./src

# Testing

test:
	uv run pytest

tox:
	uv run tox
