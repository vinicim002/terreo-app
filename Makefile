# Comandos do Térreo. Veja docs/documentacao/04-desenvolvimento.md.
.PHONY: dev down logs test test-web test-api lint e2e e2e-build e2e-build-real build-demo serve-demo perf

dev:            ## Sobe db, redis, api, worker e web
	docker compose up --build -d --renew-anon-volumes
	@echo "Interface: http://localhost:3100  ·  API: http://localhost:3100/api/health"

down:
	docker compose down

logs:
	docker compose logs -f

test: test-web test-api

test-web:
	cd system-terreo-app-frontend && npm test

test-api:
	cd system-terreo-app-backend && uv run pytest

lint:
	cd system-terreo-app-frontend && npm run lint && npm run typecheck
	cd system-terreo-app-backend && uv run ruff check . && uv run ruff format --check .

e2e:            ## Requer `make dev` rodando (testes contra o next dev, no contêiner do Playwright)
	docker compose --profile e2e run --rm e2e npx playwright test --grep-invert @build $(ARGS)

e2e-build:      ## Gera a demonstração e roda os testes @build (PWA, demonstração) no contêiner do Playwright
	cd system-terreo-app-frontend && npm run build:demo && ln -sfn out out-current
	docker compose --profile e2e run --rm -e E2E_BUILD=1 e2e npx playwright test --grep "@build(?!-real)" $(ARGS)

e2e-build-real: ## Gera a versão real (out-real/) e confere que não há atalhos de teste nem contas de exemplo
	cd system-terreo-app-frontend && npm run build:real
	docker compose --profile e2e run --rm -e E2E_BUILD=real e2e npx playwright test --grep @build-real $(ARGS)

build-demo:
	cd system-terreo-app-frontend && npm run build:demo

serve-demo:     ## Serve system-terreo-app-frontend/out na porta 3200
	cd system-terreo-app-frontend && npm run serve:out

perf:           ## Lighthouse (perfil móvel, 4G simulado) sobre o build de demonstração
	cd system-terreo-app-frontend && npm run build:demo
	docker compose --profile e2e run --rm e2e sh -c 'export CHROME_PATH=$$(ls -d /ms-playwright/chromium-*/chrome-linux*/chrome | head -1); npx lhci autorun'

