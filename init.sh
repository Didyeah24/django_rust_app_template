# Init python environment
uv init db
cp setup.py db
cd db
uv add django
uv run setup.py
cd ..

# Init rust app
cargo new app
