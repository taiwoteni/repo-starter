# The same six commands in every repo built from this template.
# Stack templates replace the bodies; the names stay the same.

-include .env
export

.PHONY: help up down test lint bench seed

help: ## List the commands
	@grep -E '^[a-z]+:.*## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "}; {printf "  make %-6s %s\n", $$1, $$2}'

up: ## Start the stack and wait until it is healthy
	docker compose up -d --wait

down: ## Stop the stack and remove its containers
	docker compose down

test: ## Run the tests (here: a smoke test of the sample service)
	./scripts/smoke.sh

lint: ## Check Definition of Done files and README sections
	./scripts/check-dod.sh

bench: ## Run the benchmark behind the README's number
	@echo "No benchmark yet. Add one and record the result in the README."

seed: ## Load demo data
	@echo "No seed data yet."
