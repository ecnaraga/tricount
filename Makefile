SRC = docker-compose.yml

all :
	docker compose -f $(SRC) up -d

ps :
	docker compose -f $(SRC) ps

psa :
	docker compose -f $(SRC) ps -a

logs :
	docker compose -f $(SRC) logs

stop :
	docker compose -f $(SRC) stop

down : stop
	docker compose -f $(SRC) down

back :
	cd backend && uv sync && uv run fastapi dev app/main.py

back-tests :
	cd backend && uv run pytest

front :
	npm --prefix frontend run dev