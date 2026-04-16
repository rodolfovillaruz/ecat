SRC = src

.PHONY: all format format-check lint typecheck test check

all: check

check: format-check lint typecheck test

format:
	isort $(SRC)
	black $(SRC)

format-check:
	isort --check-only $(SRC)
	black --check $(SRC)

lint:
	flake8 $(SRC)

typecheck:
	mypy $(SRC)

test:
	pytest

clean:
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} +
	rm -rf build/ dist/ .mypy_cache/ .pytest_cache/ .ruff_cache/

build: clean
	python -m build

publish: build
	twine upload dist/*

publish-test: build
	twine upload --repository testpypi dist/*
