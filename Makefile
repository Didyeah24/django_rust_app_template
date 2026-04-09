clean:
	rm -rf db app

init:
	./init.sh

migrations:
	cd db && uv sync && source .venv/bin/activate && uv run python manage.py makemigrations

db:
	cd db && uv sync && source .venv/bin/activate && uv run python manage.py migrate

