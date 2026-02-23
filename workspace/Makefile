# Docker Specefic Makefile

s ?= waf
cmd ?= sh
COMPOSE_PATH ?= docker-compose.yml

logs:
	sudo docker compose -f $(COMPOSE_PATH) logs $(s)

logs-f:
	sudo docker compose -f $(COMPOSE_PATH) logs -f $(s)

restart:
	sudo docker compose -f $(COMPOSE_PATH) restart $(s)

build:
	sudo docker compose -f $(COMPOSE_PATH) build

build-service:
	sudo docker compose -f $(COMPOSE_PATH) build $(s)

# Use this one with caution
fbuild:
	sudo docker compose -f $(COMPOSE_PATH) build $(s) --no-cache

up:
	sudo docker compose -f $(COMPOSE_PATH) up -d

oneup:
	sudo docker compose -f $(COMPOSE_PATH) up -d $(s)

# Use this one with caution
oneup-nodep:
	sudo docker compose -f $(COMPOSE_PATH) up -d --no-deps $(s) 

fup:
	sudo docker compose -f $(COMPOSE_PATH) up -d --build

down:
	sudo docker compose -f $(COMPOSE_PATH) down

fdown:
	sudo docker compose -f $(COMPOSE_PATH) down --volumes --rmi local

# Use this one with caution
prune:
	sudo docker compose -f $(COMPOSE_PATH) down --volumes --rmi all

ps:
	sudo docker compose -f $(COMPOSE_PATH) ps -a

exec:
	sudo docker compose -f $(COMPOSE_PATH) exec -it $(s) $(cmd)

clean: down
fclean: fdown

re: down up
fre: fdown fup

.PHONY: build fbuild up fup down fdown logs logs-f clean fclean re fre prune oneup oneup-nodep
