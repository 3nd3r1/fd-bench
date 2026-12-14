.PHONY: check lint fmt test

check: lint fmt test

lint:
	@if find . -maxdepth 3 -name '*.py' -not -path './.venv/*' | grep -q .; then \
		ruff check .; \
	else \
		echo "No Python files yet; skipping lint."; \
	fi

fmt:
	@if find . -maxdepth 3 -name '*.py' -not -path './.venv/*' | grep -q .; then \
		ruff format --check .; \
	else \
		echo "No Python files yet; skipping format check."; \
	fi

test:
	@if [ -d tests ]; then \
		uv run pytest; \
	else \
		echo "No tests/ directory yet; skipping tests."; \
	fi
