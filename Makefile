.PHONY: help install run test lint format clean
PY  := .venv/bin/python
PIP := .venv/bin/pip

# TP1, Task 7 -- the command centre of the project.
# Recipe lines MUST start with a real TAB, never spaces.
# TODO 4: write the `help` target. It prints every target of this file

help:               ## list the targets of this Makefile
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-10s %s\n", $$1, $$2}'

install:            ## create the venv and install runtime + dev dependencies
	test -d .venv || python3.12 -m venv .venv
	$(PIP) install --quiet --upgrade pip
	$(PIP) install --quiet -r requirements.txt -r requirements-dev.txt
	$(PIP) install --quiet -e .

run:                ## start the development server
	.venv/bin/flask --app app run --debug

test:               ## tests with coverage gate (fails under 80%)
	$(PY) -m pytest --cov=app --cov-report=term-missing --cov-fail-under=80

lint:               ## static checks (TP3)
	.venv/bin/ruff check app tests
	.venv/bin/black --check app tests

format:             ## rewrite files to the house style
	.venv/bin/black app tests
	.venv/bin/ruff check --fix app tests

clean:              ## remove the venv and all caches
	rm -rf .venv .pytest_cache .ruff_cache .coverage
	find . -name __pycache__ -type d -exec rm -rf {} +

.PHONY: build lock
lock:               ## recompile the lock files
	.venv/bin/pip-compile --strip-extras requirements.in
	.venv/bin/pip-compile --strip-extras requirements-dev.in

build: lint test    ## quality gates, then wheel in dist/
	rm -rf dist build *.egg-info
	$(PY) -m build --wheel
	ls -l dist/
