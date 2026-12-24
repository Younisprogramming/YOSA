"""Guest accounts, token refresh and account management."""

import hashlib
from datetime import UTC, datetime, timedelta
from typing import Any

from flask import Blueprint, Response, current_app
from flask_jwt_extended import (
    create_access_token,
    create_refresh_token,
    decode_token,
    get_jwt,
    verify_jwt_in_request,
)
from sqlalchemy import delete, select

from app.api.common import commit, current_user, login_required, parse
from app.errors import ApiError, ok
from app.extensions import db
from app.models import RefreshToken, User, UserProfile
from app.schemas import GuestIn, MePatch
from app.services import entitlements

bp = Blueprint("auth", __name__)

# A rotated token stays usable briefly in case the response was lost on a weak connection.
REUSE_GRACE = timedelta(minutes=2)


def _hash(jti: str) -> str:
    return hashlib.sha256(jti.encode()).hexdigest()


def _issue_tokens(user: User) -> dict[str, str]:
    access = create_access_token(identity=str(user.id))
    refresh = create_refresh_token(identity=str(user.id))
    claims = decode_token(refresh)
    db.session.add(
        RefreshToken(
            user_id=user.id,
            token_hash=_hash(claims["jti"]),
            expires_at=datetime.fromtimestamp(claims["exp"], UTC),
        )
    )
    return {"access_token": access, "refresh_token": refresh}


def user_dict(user: User) -> dict[str, Any]:
    return {
        "id": user.id,
        "name": user.name,
        "is_guest": user.is_guest,
        "locale": user.locale,
        "digit_style": user.digit_style,
        "has_profile": db.session.get(UserProfile, user.id) is not None,
        "entitlements": entitlements.active_features(user.id),
    }


@bp.post("/auth/guest")
def create_guest() -> tuple[Response, int]:
    data = parse(GuestIn)
    user = User(name=data.name, locale=data.locale, timezone=data.timezone, is_guest=True)
    db.session.add(user)
    db.session.flush()
    tokens = _issue_tokens(user)
    commit()
    return ok({"user": user_dict(user), **tokens}, 201)


@bp.post("/auth/refresh")
def refresh_tokens() -> tuple[Response, int]:
    verify_jwt_in_request(refresh=True)
    row = db.session.scalar(
        select(RefreshToken).where(RefreshToken.token_hash == _hash(get_jwt()["jti"]))
    )
    now = datetime.now(UTC)
    if row is None or (row.revoked_at and now - row.revoked_at > REUSE_GRACE):
        raise ApiError(401, "UNAUTHORIZED", "Session expired")
    user = db.session.get_one(User, row.user_id)
    row.revoked_at = row.revoked_at or now
    tokens = _issue_tokens(user)
    commit()
    return ok(tokens)


@bp.get("/account")
@login_required
def get_account() -> tuple[Response, int]:
    return ok(user_dict(current_user()))


@bp.patch("/account")
@login_required
def update_account() -> tuple[Response, int]:
    user = current_user()
    for field, value in parse(MePatch).model_dump(exclude_none=True).items():
        setattr(user, field, value)
    commit()
    return ok(user_dict(user))


@bp.delete("/account")
@login_required
def delete_account() -> tuple[Response, int]:
    """Remove the user and, through cascades, all of their data."""
    user_id = current_user().id
    db.session.execute(delete(User).where(User.id == user_id))
    commit()
    current_app.logger.info("Account deleted")
    return ok({"deleted": True})
