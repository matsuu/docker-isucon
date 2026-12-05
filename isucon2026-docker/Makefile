SHELL := /bin/bash
COMPOSE := docker compose --project-directory upstream -f upstream/compose.yaml -f upstream/compose.bench.yaml
BENCH_ARGS ?=

.PHONY: setup up down ps logs bench clean

setup:
	./setup.sh

up: setup
	$(COMPOSE) build app-asia
	$(COMPOSE) up -d --wait

down:
	$(COMPOSE) down

ps:
	$(COMPOSE) ps

logs:
	$(COMPOSE) logs --tail=100

bench:
	@$(COMPOSE) build bench >&2
	@$(COMPOSE) run -T --no-deps --rm bench -target http://127.0.0.1:8080 $(BENCH_ARGS)

clean:
	rm -rf upstream
