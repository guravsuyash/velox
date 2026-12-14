
# ============================================================
# Velox - Deployment & Infrastructure Automation
# ============================================================

.DEFAULT_GOAL := help

COMPOSE       := docker compose
ANSIBLE       := $(COMPOSE) run --rm ansible
INVENTORY     := /workspace/ansible/inventory.ini
PLAYBOOK      := /workspace/ansible/Velox playbook.yml
ANSIBLE_DIR   := ./deploy/ansible

# ============================================================
# Help
# ============================================================

.PHONY: help
help:
	@echo ""
	@echo "  Velox - Available Commands"
	@echo "  --------------------------"
	@echo "  make build          Build Ansible Docker image"
	@echo "  make shell          Open Ansible container shell"
	@echo "  make inventory      List configured inventory hosts"
	@echo "  make ping           Test SSH connectivity"
	@echo "  make syntax         Validate playbook syntax"
	@echo "  make check          Run Ansible dry-run"
	@echo "  make deploy         Execute deployment playbook"
	@echo "  make deploy-tags    Deploy using specified tags"
	@echo "  make clean          Remove stopped containers"
	@echo "  make logs           Show container logs"
	@echo ""

# ============================================================
# Docker Operations
# ============================================================

.PHONY: build
build:
	$(COMPOSE) build ansible

.PHONY: shell
shell:
	$(COMPOSE) run --rm --entrypoint sh ansible

.PHONY: ps
ps:
	$(COMPOSE) ps

.PHONY: logs
logs:
	$(COMPOSE) logs ansible

# ============================================================
# Ansible Inventory
# ============================================================

.PHONY: inventory
inventory:
	$(ANSIBLE) ansible-inventory -i $(INVENTORY) --list

.PHONY: graph
graph:
	$(ANSIBLE) ansible-inventory -i $(INVENTORY) --graph

# ============================================================
# Connectivity
# ============================================================

.PHONY: ping
ping:
	$(ANSIBLE) ansible all -i $(INVENTORY) -m ping

# ============================================================
# Playbook Validation
# ============================================================

.PHONY: syntax
syntax:
	$(ANSIBLE) ansible-playbook -i $(INVENTORY) "$(PLAYBOOK)" --syntax-check

.PHONY: check
check:
	$(ANSIBLE) ansible-playbook -i $(INVENTORY) "$(PLAYBOOK)" --check --diff

# ============================================================
# Deployment
# ============================================================

.PHONY: deploy
deploy:
	$(ANSIBLE) ansible-playbook -i $(INVENTORY) "$(PLAYBOOK)"

.PHONY: deploy-verbose
deploy-verbose:
	$(ANSIBLE) ansible-playbook -i $(INVENTORY) "$(PLAYBOOK)" -vvv

.PHONY: deploy-tags
deploy-tags:
	@test -n "$(TAGS)" || (echo "Usage: make deploy-tags TAGS=nginx" && exit 1)
	$(ANSIBLE) ansible-playbook -i $(INVENTORY) "$(PLAYBOOK)" --tags "$(TAGS)"

# ============================================================
# Maintenance
# ============================================================

.PHONY: clean
clean:
	$(COMPOSE) down --remove-orphans

.PHONY: rebuild
rebuild:
	$(COMPOSE) build --no-cache ansible
