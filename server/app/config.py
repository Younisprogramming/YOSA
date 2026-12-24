"""Application configuration. Secrets come from environment variables only."""

import os
import secrets
from datetime import timedelta
from typing import Any


class Config:
    SQLALCHEMY_DATABASE_URI = os.environ.get("DATABASE_URL", "")
    JWT_SECRET_KEY = os.environ.get("JWT_SECRET_KEY", "")
    JWT_ACCESS_TOKEN_EXPIRES = timedelta(minutes=15)
    # Guests have no password, so a long refresh lifetime avoids silently losing their data.
    JWT_REFRESH_TOKEN_EXPIRES = timedelta(days=365)
    CORS_ORIGINS = os.environ.get("CORS_ORIGINS", "")
    # Overrides for services.nutrition_config.NutritionConfig fields.
    NUTRITION: dict[str, Any] = {}
    MAX_CONTENT_LENGTH = 64 * 1024


class DevelopmentConfig(Config):
    CORS_ORIGINS = os.environ.get("CORS_ORIGINS", "http://localhost:5555")
    # A random key per process means tokens do not survive a restart unless one is provided.
    JWT_SECRET_KEY = os.environ.get("JWT_SECRET_KEY") or secrets.token_hex(32)


class ProductionConfig(Config):
    @classmethod
    def validate(cls) -> None:
        missing = [
            name
            for name, value in (
                ("DATABASE_URL", cls.SQLALCHEMY_DATABASE_URI),
                ("JWT_SECRET_KEY", cls.JWT_SECRET_KEY),
            )
            if not value
        ]
        if missing:
            raise RuntimeError(f"Missing environment variables: {', '.join(missing)}")


CONFIGS: dict[str, type[Config]] = {
    "development": DevelopmentConfig,
    "production": ProductionConfig,
}
