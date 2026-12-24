"""Shared helpers for route handlers."""

from collections.abc import Callable
from datetime import date
from functools import wraps
from typing import Any, TypeVar, cast

from flask import g, request
from flask_jwt_extended import get_jwt_identity, verify_jwt_in_request
from pydantic import BaseModel, ValidationError

from app.errors import ApiError
from app.extensions import db
from app.models import User
from app.services import entitlements

F = TypeVar("F", bound=Callable[..., Any])
S = TypeVar("S", bound=BaseModel)


def login_required(view: F) -> F:
    @wraps(view)
    def wrapper(*args: Any, **kwargs: Any) -> Any:
        verify_jwt_in_request()
        user = db.session.get(User, int(get_jwt_identity()))
        if user is None:
            raise ApiError(401, "UNAUTHORIZED", "Account not found")
        g.user = user
        return view(*args, **kwargs)

    return cast(F, wrapper)


def requires_entitlement(feature: str) -> Callable[[F], F]:
    """Use below @login_required."""

    def decorator(view: F) -> F:
        @wraps(view)
        def wrapper(*args: Any, **kwargs: Any) -> Any:
            if not entitlements.has_entitlement(current_user().id, feature):
                raise ApiError(403, "PREMIUM_REQUIRED", "This is a Premium feature")
            return view(*args, **kwargs)

        return cast(F, wrapper)

    return decorator


def current_user() -> User:
    return cast(User, g.user)


def parse(schema: type[S]) -> S:
    payload = request.get_json(silent=True)
    if payload is None:
        if request.get_data():
            raise ApiError(400, "INVALID_JSON", "Request body must be JSON")
        payload = {}
    try:
        return schema.model_validate(payload)
    except ValidationError as error:
        fields = [
            {"field": ".".join(str(p) for p in item["loc"]), "message": item["msg"]}
            for item in error.errors()
        ]
        raise ApiError(
            422, "VALIDATION_ERROR", "Some values are not valid", {"fields": fields}
        ) from error


def parse_date(value: str | None, default: date) -> date:
    if not value:
        return default
    try:
        return date.fromisoformat(value)
    except ValueError as error:
        raise ApiError(422, "INVALID_DATE", "Use YYYY-MM-DD") from error


def commit() -> None:
    db.session.commit()
