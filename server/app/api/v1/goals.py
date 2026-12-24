"""Profile and daily targets."""

from typing import Any

from flask import Blueprint, Response, request

from app.api.common import commit, current_user, login_required, parse, parse_date
from app.errors import ok
from app.models import UserProfile
from app.schemas import ProfileIn
from app.services import adjustments, targets
from app.services.clock import user_today

bp = Blueprint("goals", __name__)


def _profile_dict(profile: UserProfile) -> dict[str, Any]:
    return {
        "gender": profile.gender,
        "birth_date": profile.birth_date.isoformat(),
        "weight_kg": profile.weight_kg,
        "height_cm": profile.height_cm,
        "activity_level": profile.activity_level,
        "goal": profile.goal,
        "meals_per_day": profile.meals_per_day,
    }


@bp.get("/profile")
@login_required
def get_profile() -> tuple[Response, int]:
    return ok(_profile_dict(targets.require_profile(current_user().id)))


@bp.put("/profile")
@login_required
def put_profile() -> tuple[Response, int]:
    user = current_user()
    target = targets.save_profile(user, parse(ProfileIn))
    adjustments.cancel_open(user)
    commit()
    return ok(
        {
            "profile": _profile_dict(targets.require_profile(user.id)),
            "target": targets.target_dict(target),
        }
    )


@bp.get("/targets/current")
@login_required
def current_target() -> tuple[Response, int]:
    user = current_user()
    day = parse_date(request.args.get("date"), user_today(user))
    target = targets.target_for(user.id, day)
    return ok(targets.target_dict(target, adjustments.kcal_adjustment(user.id, day)))
