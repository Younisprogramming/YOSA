"""Meal logs, the weekly report and water logs."""

from typing import Any

from flask import Blueprint, Response, current_app, request
from sqlalchemy import func, select

from app.api.common import commit, current_user, login_required, parse, parse_date
from app.errors import ApiError, ok
from app.extensions import db
from app.models import WaterLog
from app.schemas import LogIn, LogPatch, WaterIn
from app.services import meal_logs
from app.services.clock import user_today

bp = Blueprint("logs", __name__)


@bp.post("/logs")
@login_required
def create_log() -> tuple[Response, int]:
    log, created = meal_logs.create_log(current_user(), parse(LogIn))
    commit()
    return ok(meal_logs.log_dict(log), 201 if created else 200)


@bp.get("/logs")
@login_required
def day_logs() -> tuple[Response, int]:
    user = current_user()
    return ok(
        meal_logs.day_logs(user.id, parse_date(request.args.get("date"), user_today(user)))
    )


@bp.get("/logs/weekly")
@login_required
def weekly() -> tuple[Response, int]:
    """`week` is any date inside the wanted week."""
    user = current_user()
    day = parse_date(request.args.get("week"), user_today(user))
    return ok(meal_logs.weekly(user, day, current_app.config["WEEK_STARTS_ON"]))


@bp.patch("/logs/<int:log_id>")
@login_required
def update_log(log_id: int) -> tuple[Response, int]:
    log = meal_logs.update_log(current_user(), log_id, parse(LogPatch))
    commit()
    return ok(meal_logs.log_dict(log))


@bp.delete("/logs/<int:log_id>")
@login_required
def delete_log(log_id: int) -> tuple[Response, int]:
    meal_logs.delete_log(current_user(), log_id)
    commit()
    return ok({"deleted": True})


def _water_dict(log: WaterLog) -> dict[str, Any]:
    return {
        "id": log.id,
        "volume_ml": log.volume_ml,
        "container": log.container,
        "logged_at": log.logged_at.isoformat(),
        "log_date": log.log_date.isoformat(),
        "client_uuid": log.client_uuid,
    }


def water_total(user_id: int, day: Any) -> int:
    return int(
        db.session.scalar(
            select(func.coalesce(func.sum(WaterLog.volume_ml), 0)).where(
                WaterLog.user_id == user_id, WaterLog.log_date == day
            )
        )
        or 0
    )


@bp.post("/water")
@login_required
def create_water() -> tuple[Response, int]:
    user = current_user()
    data = parse(WaterIn)
    existing = db.session.scalar(
        select(WaterLog).where(
            WaterLog.user_id == user.id, WaterLog.client_uuid == str(data.client_uuid)
        )
    )
    if existing:
        return ok(_water_dict(existing))
    meal_logs.check_log_date(user, data.log_date)
    log = WaterLog(
        user_id=user.id,
        **data.model_dump(exclude={"client_uuid"}),
        client_uuid=str(data.client_uuid),
    )
    db.session.add(log)
    commit()
    return ok(_water_dict(log), 201)


@bp.get("/water")
@login_required
def day_water() -> tuple[Response, int]:
    user = current_user()
    day = parse_date(request.args.get("date"), user_today(user))
    logs = db.session.scalars(
        select(WaterLog)
        .where(WaterLog.user_id == user.id, WaterLog.log_date == day)
        .order_by(WaterLog.logged_at, WaterLog.id)
    )
    return ok(
        {"logs": [_water_dict(log) for log in logs], "total_ml": water_total(user.id, day)}
    )


@bp.delete("/water/<int:log_id>")
@login_required
def delete_water(log_id: int) -> tuple[Response, int]:
    log = db.session.get(WaterLog, log_id)
    if log is None or log.user_id != current_user().id:
        raise ApiError(404, "LOG_NOT_FOUND", "Log not found")
    db.session.delete(log)
    commit()
    return ok({"deleted": True})
