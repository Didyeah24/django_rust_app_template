clean:
	rm -rf db app

init:
	./init.sh

migrations:
	cd db && uv sync && source .venv/bin/activate && uv run python manage.py makemigrations

migrate:
	cd db && uv sync && source .venv/bin/activate && uv run python manage.py migrate

entities:
	sea-orm-cli generate entity -u sqlite://db/db.sqlite3 -o app/src/entities

