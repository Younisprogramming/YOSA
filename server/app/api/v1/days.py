"""Dashboard summary, finishing a day and adjustment suggestions."""

from datetime import date

from flask import Blueprint, Response, request
from sqlalchemy import select

from app.api.common import commit, current_user, login_required, parse, parse_date
from app.api.v1.logs import water_total
from app.errors import ApiError, ok
from app.extensions import db
from app.models import AdjustmentProposal
from app.schemas import CloseDayIn
from app.services import adjustments, meal_logs, plans, targets
from app.services.clock import user_today

bp = Blueprint("days", __name__)


def _date(value: str) -> date:
    return parse_date(value, date.min)


@bp.get("/days/<day>")
@login_required
def day_summary(day: str) -> tuple[Response, int]:
    user = current_user()
    current = _date(day)
    target = targets.target_for(user.id, current)
    logs = meal_logs.day_logs(user.id, current)
    closure = adjustments.get_closure(user.id, current)
    pending = adjustments.pending_proposal(user.id)
    return ok(
        {
            "date": current.isoformat(),
            "target": targets.target_dict(
                target, adjustments.kcal_adjustment(user.id, current)
            ),
            "consumed": logs["totals"],
            "logs": logs["logs"],
            "water_ml": water_total(user.id, current),
            "plan": plans.plan_view(user, current),
            "closure": adjustments.closure_dict(closure) if closure else None,
            "pending_adjustment": adjustments.proposal_dict(pending) if pending else None,
        }
    )


@bp.post("/days/<day>/close")
@login_required
def close_day(day: str) -> tuple[Response, int]:
    data = parse(CloseDayIn)
    result = adjustments.close_day(current_user(), _date(day), data.confirm_low_intake)
    commit()
    return ok(result)


@bp.get("/adjustments")
@login_required
def list_adjustments() -> tuple[Response, int]:
    statement = select(AdjustmentProposal).where(
        AdjustmentProposal.user_id == current_user().id
    )
    if status := request.args.get("status"):
        statement = statement.where(AdjustmentProposal.status == status)
    rows = db.session.scalars(statement.order_by(AdjustmentProposal.id.desc()).limit(30))
    return ok([adjustments.proposal_dict(row) for row in rows])


@bp.get("/adjustments/preview")
@login_required
def preview() -> tuple[Response, int]:
    delta = request.args.get("delta", type=int)
    if delta is None or not -2000 <= delta <= 2000:
        raise ApiError(422, "VALIDATION_ERROR", "delta must be between -2000 and 2000")
    today = user_today(current_user())
    targets.target_for(current_user().id, today)
    return ok(adjustments.preview(current_user(), delta))


@bp.post("/adjustments/<int:proposal_id>/approve")
@login_required
def approve(proposal_id: int) -> tuple[Response, int]:
    proposal = adjustments.approve(current_user(), proposal_id)
    commit()
    return ok(adjustments.proposal_dict(proposal))


@bp.post("/adjustments/<int:proposal_id>/reject")
@login_required
def reject(proposal_id: int) -> tuple[Response, int]:
    proposal = adjustments.reject(current_user(), proposal_id)
    commit()
    return ok(adjustments.proposal_dict(proposal))


@bp.post("/adjustments/<int:proposal_id>/revert")
@login_required
def revert(proposal_id: int) -> tuple[Response, int]:
    proposal = adjustments.revert(current_user(), proposal_id)
    commit()
    return ok(adjustments.proposal_dict(proposal))
