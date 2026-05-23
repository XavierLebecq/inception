NAME = inception

COMPOSE = docker compose -f docker-compose.yml

all:
	mkdir -p ./data/wordpress
	mkdir -p ./data/mariadb
	$(COMPOSE) up --build -d

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

clean:
	$(COMPOSE) down --volumes

fclean:
	$(COMPOSE) down --volumes --rmi all
	rm -rf ./data/wordpress
	rm -rf ./data/mariadb
	docker system prune -af

re: fclean all

logs:
	$(COMPOSE) logs -f

ps:
	$(COMPOSE) ps

.PHONY: all up down clean fclean re logs ps
																			CLEAN
clean2:
	-docker rm -f $$(docker ps -aq)
	-docker volume -y rm $$(docker volume ls -q)
	-docker volume -y prune
	-chmod -R 777 ./data
	-rm -rf ./data
	-docker network -y rm $$(docker network ls -q --filter type=custom)



fclean2: clean
	@rm -rf $(NAME)
	docker compose -f srcs/docker-compose.yml down -v --remove-orphans
	docker system prune -af
	docker volume prune -af

