"""Application errors and the shared response envelope."""

from typing import Any

from flask import Response, jsonify


class ApiError(Exception):
    def __init__(
        self, status: int, code: str, message: str, details: dict[str, Any] | None = None
    ) -> None:
        super().__init__(message)
        self.status = status
        self.code = code
        self.message = message
        self.details = details


def ok(data: Any, status: int = 200) -> tuple[Response, int]:
    return jsonify({"data": data, "error": None}), status


def fail(
    status: int, code: str, message: str, details: dict[str, Any] | None = None
) -> tuple[Response, int]:
    error: dict[str, Any] = {"code": code, "message": message}
    if details:
        error["details"] = details
    return jsonify({"data": None, "error": error}), status
