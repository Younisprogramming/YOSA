"""Premium feature checks. A payment integration only needs to write entitlement rows."""

from datetime import UTC, datetime

from sqlalchemy import select

from app.extensions import db
from app.models import Entitlement

FEATURES = ("meal_swap", "custom_plan")


def active_features(user_id: int) -> list[str]:
    now = datetime.now(UTC)
    rows = db.session.scalars(
        select(Entitlement).where(Entitlement.user_id == user_id, Entitlement.status == "active")
    )
    return sorted(row.feature for row in rows if row.expires_at is None or row.expires_at > now)


def has_entitlement(user_id: int, feature: str) -> bool:
    return feature in active_features(user_id)


def grant(user_id: int, feature: str, source: str) -> None:
    row = db.session.scalar(
        select(Entitlement).where(Entitlement.user_id == user_id, Entitlement.feature == feature)
    ) or Entitlement(user_id=user_id, feature=feature)
    row.status = "active"
    row.source = source
    row.expires_at = None
    db.session.add(row)
