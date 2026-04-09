# Init python environment
uv init db
cp setup.py db
cd db
uv add django
uv run setup.py app1
cd ..

# Init rust app
cargo new app
