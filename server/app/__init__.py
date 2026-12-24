"""Application factory."""

import os
from pathlib import Path
from typing import Any

import click
from flask import Flask, Response, request
from werkzeug.exceptions import HTTPException

from app.config import CONFIGS, ProductionConfig
from app.errors import ApiError, fail
from app.extensions import db, jwt, migrate

MIGRATIONS = Path(__file__).resolve().parents[1] / "migrations"


def create_app(
    config_name: str | None = None, overrides: dict[str, Any] | None = None
) -> Flask:
    name = config_name or os.environ.get("APP_ENV", "production")
    config = CONFIGS[name]
    app = Flask(__name__)
    app.config.from_object(config)
    app.config["WEEK_STARTS_ON"] = 5  # Saturday, as in Egypt and the Gulf
    app.config.update(overrides or {})
    if config is ProductionConfig and not overrides:
        ProductionConfig.validate()

    db.init_app(app)
    migrate.init_app(app, db, directory=str(MIGRATIONS))
    jwt.init_app(app)

    from app import models  # noqa: F401  (registers tables)
    from app.api import v1

    v1.register(app)
    _register_errors(app)
    _register_cors(app)
    _register_commands(app)
    return app


def _register_errors(app: Flask) -> None:
    @app.errorhandler(ApiError)
    def api_error(error: ApiError) -> tuple[Response, int]:
        db.session.rollback()
        return fail(error.status, error.code, error.message, error.details)

    @app.errorhandler(HTTPException)
    def http_error(error: HTTPException) -> tuple[Response, int]:
        code = error.name.upper().replace(" ", "_")
        return fail(error.code or 500, code, error.description or error.name)

    @app.errorhandler(Exception)
    def unexpected(error: Exception) -> tuple[Response, int]:
        db.session.rollback()
        # Only the exception type: messages can contain health data from SQL parameters.
        app.logger.error("Unhandled %s on %s", type(error).__name__, request.path)
        return fail(500, "INTERNAL_ERROR", "Something went wrong")

    @jwt.unauthorized_loader
    def missing_token(_: str) -> tuple[Response, int]:
        return fail(401, "UNAUTHORIZED", "Sign in required")

    @jwt.invalid_token_loader
    def invalid_token(_: str) -> tuple[Response, int]:
        return fail(401, "UNAUTHORIZED", "Invalid session")

    @jwt.expired_token_loader
    def expired_token(_: dict[str, Any], __: dict[str, Any]) -> tuple[Response, int]:
        return fail(401, "TOKEN_EXPIRED", "Session expired")


def _register_cors(app: Flask) -> None:
    """Only needed for the browser preview; mobile apps do not send an Origin."""
    allowed = {o.strip() for o in app.config["CORS_ORIGINS"].split(",") if o.strip()}

    @app.after_request
    def add_cors(response: Response) -> Response:
        origin = request.headers.get("Origin")
        if origin in allowed:
            response.headers["Access-Control-Allow-Origin"] = origin
            response.headers["Access-Control-Allow-Headers"] = "Authorization, Content-Type"
            response.headers["Access-Control-Allow-Methods"] = "GET, POST, PUT, PATCH, DELETE"
            response.headers["Vary"] = "Origin"
        return response


def _register_commands(app: Flask) -> None:
    from app.services import entitlements, seed

    @app.cli.command("seed")
    def seed_command() -> None:
        foods, templates = seed.seed_all()
        click.echo(f"Seeded {foods} foods and {templates} meal templates")

    @app.cli.command("grant-premium")
    @click.argument("user_id", type=int)
    def grant_premium(user_id: int) -> None:
        """Development only: unlock Premium features for one user."""
        if os.environ.get("APP_ENV") != "development":
            raise click.ClickException("Only available when APP_ENV=development")
        for feature in entitlements.FEATURES:
            entitlements.grant(user_id, feature, "development")
        db.session.commit()
        click.echo(f"Premium granted to user {user_id}")
