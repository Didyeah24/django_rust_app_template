# Init python environment
uv init db
cp setup.py db
cd db
uv add django
uv run setup.py app1
cd ..

# Init rust app
cargo install sea-orm-cli@^2
cargo new app
cd app
cargo add sea-orm@^2 --features sqlx-sqlite,runtime-tokio-native-tls
cargo add tokio --features full
cd ..
