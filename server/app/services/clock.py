"""Calendar helpers. Log dates are always the user's local day."""

from datetime import date, datetime
from zoneinfo import ZoneInfo

from app.models import User


def user_today(user: User) -> date:
    return datetime.now(ZoneInfo(user.timezone)).date()
