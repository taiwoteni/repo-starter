# repo-starter

[![CI](https://github.com/taiwoteni/repo-starter/actions/workflows/ci.yml/badge.svg)](https://github.com/taiwoteni/repo-starter/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A language-agnostic starting point for a small, well-documented service. Every repo made from it has the same shape: a README that leads with the problem, decision records, a failure-modes page, CI with a secret scan, and six `make` commands they all share.

## Use it

```sh
gh repo create my-service --template taiwoteni/repo-starter --public --clone
cd my-service
./scripts/init.sh     # asks for name, one-line description and owner; deletes itself
pre-commit install    # secret scan (gitleaks) and format checks before every commit
make up && make test
```

Or on GitHub: **Use this template → Create a new repository**, then clone it and run `./scripts/init.sh`.

`init.sh` fills in the placeholders, swaps this README and the changelog for the project versions in `.template/`, and removes itself and `.template/`.

## What's inside

| Path | Purpose |
| --- | --- |
| `.template/README.md` | Project README: problem in two sentences, Mermaid diagram, quick start, hard number, failure modes, future work |
| `docs/decisions/` | ADR template (`0000`) and the first record (`0001`) |
| `docs/architecture.md` | Mermaid context and sequence skeletons |
| `docs/failure-modes.md` | What breaks, when, and how you'd know |
| `docs/case-study.md` | 150 to 250 word write-up, ready to paste into a portfolio |
| `docs/progress.md` | Weekly outcomes log |
| `.github/` | CI, issue and PR templates, Dependabot |
| `.pre-commit-config.yaml` | gitleaks plus whitespace, YAML and private-key checks |
| `docker-compose.yml` | Sample service with a health check |
| `scripts/` | `init.sh`, `check-dod.sh` (Definition of Done check), `smoke.sh` |

## Commands

| Command | What it does here | What a stack template makes it do |
| --- | --- | --- |
| `make up` / `make down` | Start or stop the Compose stack, waiting for health checks | Same, with the real service and database |
| `make test` | Smoke test: start the stack, hit `/healthz`, stop it | Unit and integration tests |
| `make lint` | Check the Definition of Done files and README sections | Adds the language linters and formatters |
| `make bench` / `make seed` | Placeholders | Load test, demo data |

## Pinned versions

Checked against each project's latest release on 15 Dec 2026.

| Tool | Version |
| --- | --- |
| `actions/checkout` | v7 |
| gitleaks | 8.30.1 |
| `pre-commit/pre-commit-hooks` | v6.0.0 |
| nginx (sample service) | 1.30.9-alpine |

Dependabot opens weekly PRs for the Actions and Docker images.

## Stack templates

Built from this one, each adding a real service, its tests and more `make` commands:

- [template-spring-postgres](https://github.com/taiwoteni/template-spring-postgres): Spring Boot, PostgreSQL, Testcontainers.
- [template-node-ts](https://github.com/taiwoteni/template-node-ts): Node, strict TypeScript, Fastify, Vitest.
- [template-flutter-package](https://github.com/taiwoteni/template-flutter-package): a Dart package with a Flutter example app and a shelf reference server, with a pub.dev dry run in CI.

## Built from it

Through template-spring-postgres:

- [ledger-escrow](https://github.com/taiwoteni/ledger-escrow): a double-entry ledger and escrow state machine, with idempotent writes and nightly reconciliation.
- [policy-engine](https://github.com/taiwoteni/policy-engine): multi-tenant authorization with policies as data and a tamper-evident audit log.

Through template-node-ts:

- [delivery-forecast](https://github.com/taiwoteni/delivery-forecast): Monte Carlo delivery forecasts from past throughput, with a backtest that measures how often the forecast was right.
- [llm-router](https://github.com/taiwoteni/llm-router): routes each request to a model under a budget, traces every call with tokens and cost, and replays stored traces on another model.
- [webhook-delivery](https://github.com/taiwoteni/webhook-delivery): signed webhooks on a Postgres queue, retried with backoff into a dead-letter queue, with per-endpoint isolation.

## Licence

[MIT](LICENSE)
