clean:
	rm -rf db app

init:
	./init.sh

migrations:
	cd db && uv sync && source .venv/bin/activate && uv run python manage.py makemigrations

migrate:
	cd db && uv sync && source .venv/bin/activate && uv run python manage.py migrate

entities:
	rm -rf app/src/entities
	sea-orm-cli generate entity -u sqlite://db/db.sqlite3 -o app/src/entities --ignore-tables django_migrations

bd:
	make migrations
	make migrate
	make entities

