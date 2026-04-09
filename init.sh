# Init python environment
uv init db
cp setup.py db
cd db
uv add django
uv run setup.py main
rm main.py
rm setup.py
cd ..

# Init rust app
cargo install sea-orm-cli@^2.0.0-rc
cargo new app
cd app
cargo add sea-orm@^2.0.0-rc --features sqlx-sqlite,runtime-tokio-native-tls
cargo add tokio --features full
cargo add dotenvy

echo 'DATABASE_URL=sqlite://../db/db.sqlite3' >.env

cat >src/main.rs <<'EOF'
use tokio::sync::OnceCell;

use sea_orm::{Database, DatabaseConnection};

mod entities;

static DB: OnceCell<DatabaseConnection> = OnceCell::const_new();

async fn init_db() -> Result<DatabaseConnection, sea_orm::DbErr> {
    dotenvy::dotenv().ok();
    let database_url = std::env::var("DATABASE_URL").expect("DATABASE_URL must be set");
    Database::connect(database_url).await
}

#[tokio::main]
async fn main() {
    let db = DB
        .get_or_try_init(init_db)
        .await
        .expect("DB failed to connect");

    match db.ping().await {
        Ok(()) => println!("DB connection works"),
        Err(e) => eprintln!("DB connection failed: {:?}", e),
    }

    // example of use with a model Car
    // use entities::prelude::Car;
    // use sea_orm::EntityTrait;
    // if let Ok(Some(car)) = Car::find().one(db).await {
    //     println!("Car found: {:?}", car);
    // }
}
EOF
cd ..
make bd
cd app
cargo run
