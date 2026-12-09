# ThermoScan - Root Makefile
# Quick local setup for running the backend stack on any machine (Docker required)

SHELL := /bin/bash
.DEFAULT_GOAL := help

COMPOSE_LOCAL := docker compose -f docker-compose.yml -f docker-compose.local.yml

.PHONY: help up down logs status seed reset-db clean-db test-backend

help: ## Exibe a lista de comandos disponíveis
	@echo "=============================================================="
	@echo "  ThermoScan - Comandos Rápidos (Raiz do Projeto)"
	@echo "=============================================================="
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z0-9_-]+:.*?## / {printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)
	@echo ""
	@echo "Primeira vez rodando o backend?"
	@echo "  1. make up      -> sobe PostgreSQL, API (:8080) e Mailpit (:8025)"
	@echo "  2. make seed    -> (opcional) cria usuários base + admin (senha: teste123)"
	@echo ""

up: ## Sobe o backend completo localmente via Docker (PostgreSQL + API + Mailpit)
	@echo "==> Subindo stack local (PostgreSQL + API + Mailpit)..."
	@$(COMPOSE_LOCAL) up -d --build --remove-orphans --wait
	@echo ""
	@echo "=============================================================="
	@echo "  Backend ThermoScan rodando!"
	@echo "=============================================================="
	@echo "  API:     http://localhost:8080"
	@echo "  Mailpit: http://localhost:8025"
	@echo ""
	@echo "  Dica: o banco NAO foi populado automaticamente."
	@echo "  Se quiser popular com os usuários base e o admin (senha: teste123),"
	@echo "  rode: make seed"
	@echo "=============================================================="

seed: ## Popula o banco com empresa/usuários base e admin@thermoscan.local (senha: teste123)
	@$(MAKE) -C software/backend db-seed

down: ## Para e remove os contêineres da stack local (mantém o volume do banco)
	@echo "==> Parando stack local..."
	@$(COMPOSE_LOCAL) down

logs: ## Acompanha os logs em tempo real da stack local
	@$(COMPOSE_LOCAL) logs -f

status: ## Mostra o status dos contêineres da stack local
	@$(COMPOSE_LOCAL) ps

reset-db: ## Limpa dados operacionais/empresas e reaplica o seed base (CUIDADO: apaga dados)
	@$(MAKE) -C software/backend db-reset

clean-db: ## Limpa dados operacionais/empresas mantendo apenas o System Admin
	@$(MAKE) -C software/backend db-clean

test-backend: ## Executa os testes unitários do backend Go
	@$(MAKE) -C software/backend test
