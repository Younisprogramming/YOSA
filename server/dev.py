"""One-command local server: bundled PostgreSQL, migrations, seed data, Flask.

Usage: python dev.py
"""

import os
import subprocess
import time
from pathlib import Path

import pgserver
from flask_migrate import upgrade

ROOT = Path(__file__).resolve().parent


def database_url() -> str:
    # After an unclean shutdown, recovery on Windows can outlast pgserver's start timeout.
    # PostgreSQL keeps starting in the background, so asking again succeeds.
    for attempt in range(1, 7):
        try:
            server = pgserver.get_server(ROOT / ".pgdata")
            break
        except subprocess.TimeoutExpired:
            if attempt == 6:
                raise
            print("Database is still recovering, retrying...")
            time.sleep(10)
    return str(server.get_uri()).replace("postgresql://", "postgresql+psycopg://", 1)


def main() -> None:
    os.environ.setdefault("APP_ENV", "development")
    url = os.environ.get("DATABASE_URL") or database_url()
    secret_file = ROOT / ".pgdata" / "dev-jwt-secret"
    if not os.environ.get("JWT_SECRET_KEY"):
        # Keep sessions valid across restarts without putting a key in the repository.
        secret_file.parent.mkdir(exist_ok=True)
        if not secret_file.exists():
            secret_file.write_text(os.urandom(32).hex(), encoding="ascii")
        os.environ["JWT_SECRET_KEY"] = secret_file.read_text(encoding="ascii")

    from app import create_app
    from app.services import seed

    app = create_app(
        overrides={
            "SQLALCHEMY_DATABASE_URI": url,
            "JWT_SECRET_KEY": os.environ["JWT_SECRET_KEY"],
        }
    )
    with app.app_context():
        upgrade()
        foods, templates = seed.seed_all()
        print(f"Database ready: {foods} foods, {templates} meal templates")
    # Loopback only. An Android emulator reaches it through 10.0.2.2.
    app.run(host="127.0.0.1", port=int(os.environ.get("PORT", "5000")))


if __name__ == "__main__":
    main()
