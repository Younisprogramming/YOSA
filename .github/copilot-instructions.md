# Project Rules — MVP (Flutter + Flask)

## Overview
- YOSA (يوس): calorie and macro tracking, self-built meal plans, water tracking, safe calorie goals with weekly reports, and gradual over/under-eating compensation.
- First markets: Egypt and the Gulf. Default UI language: English, with full Arabic (RTL) support. The device language does not override the default; the user's choice is remembered.
- Frontend: Flutter (Dart). Backend: Python with Flask for the REST API. Database: PostgreSQL via SQLAlchemy.
- This is the MVP. Features outside the MVP scope below must not be built yet, even if mentioned in older docs or chats. Ask before adding anything not listed here.

## MVP Scope (build this only)
In scope:
- Full English + Arabic (RTL) UI.
- Splash, value carousel, guest start with a name, setup questions (gender, age, weight, height, activity level, goal, meals per day).
- Module hub: Food, and Gym shown as "coming soon".
- First-time calories and macros intro, and a tap-through tutorial for the rebalancing feature.
- Self-built meal plan (3-5 meal slots) validated against the daily calorie and macro budget.
- Manual meal logging by weight (keyboard entry, no photo/AI estimation).
- Calorie and macro totals, daily and weekly.
- A curated local food database (Egyptian/Gulf dishes), with raw/cooked state support for foods whose weight changes when cooked.
- Water tracker with 1500 / 650 / 300 ml quick-add.
- Safe calorie goals: a minimum floor and a capped weekly loss rate.
- Weekly report screen.
- Item-level compensation suggestion (spread over 4 days, user must approve).
- Premium (locked UI only): equivalent meal swaps and custom meal plans show a Premium badge and a "coming soon" screen. The swap engine exists behind an entitlement check; nobody is entitled outside development.

Out of scope for now (do not build):
- Manual entry of a coach's diet plan (replaced by the self-built meal plan).
- Coach accounts, coach dashboards, or client management for coaches.
- Exercise/workout form correction (camera-based pose estimation).
- AI photo-based calorie estimation.
- Payments, subscriptions, in-app purchases.
- Apple Health / Google Fit integration.

## Project Structure
- `app/`: Flutter app.
  - `lib/core/`: constants, theme, shared utilities, API client, error handling.
  - `lib/features/<feature_name>/`: one folder per feature, each with `data/`, `domain/`, and `presentation/`.
  - `lib/l10n/`: Arabic and English translation files.
- `server/`: Flask backend.
  - `app/__init__.py`: application factory `create_app`.
  - `app/api/v1/`: Blueprints per resource (auth, meals, foods, plans, goals, reports).
  - `app/models/`: SQLAlchemy models.
  - `app/services/`: business logic (calorie calculation, meal swap matching, overeating compensation, safe goals). Business logic must not live in route handlers.
  - `app/schemas/`: input and output validation (Marshmallow or Pydantic).
  - `tests/`: pytest tests.
- Never mix frontend and backend code in the same folder.

## Flutter Rules
- Write widgets as `StatelessWidget` or `ConsumerWidget`. Use `StatefulWidget` only for local UI state, such as an `AnimationController`.
- State management: Riverpod. Do not use `setState` for state shared across screens. Put providers inside each feature folder.
- Use Dart null safety strictly. Avoid `!` unless the null check is obvious just above it. Avoid `dynamic` unless necessary, and comment why.
- Models are immutable classes with `fromJson` and `toJson`. For complex models, use `freezed` and `json_serializable`.
- Formatting: `dart format`. Analysis: `flutter analyze` must report no issues before a task is finished.
- All user-visible text comes from `l10n` files. Never hardcode Arabic or English strings in widgets.
- Layout direction: use `EdgeInsetsDirectional`, `AlignmentDirectional`, and `start`/`end` instead of `left`/`right`, so RTL works correctly.
- Nutrition numbers use Western digits (0-9) unless the user setting says otherwise.
- Never store sensitive health data in plain `SharedPreferences`. Use `flutter_secure_storage` for tokens.
- **Meal weight entry screen**: when a food item has both a `raw` and `cooked` database row, show a toggle labeled "قبل الطبخ / بعد الطبخ" ("Before cooking / After cooking") next to the weight field, defaulting to unselected. Below the field, show a short helper line:
  - AR: "اختار الحالة اللي وزنت فيها الأكل: قبل الطبخ أو بعده. لو مش متأكد، الغالب إن الوزن بعد الطبخ."
  - EN: "Pick the state you weighed the food in: before or after cooking. Not sure? Weighing after cooking is the more common case."
  - If the food item has only one state in the database, hide the toggle and skip the helper line.

## Flask and Backend Rules
- Python 3.11 or newer. Add type hints to all public functions. Verify with `mypy` or `pyright`.
- All endpoints start with `/api/v1/`. When a response shape changes, create `/api/v2/` and do not break the old version.
- Responses are always JSON with the same shape:
  - Success: `{"data": ..., "error": null}`
  - Failure: `{"data": null, "error": {"code": "SNAKE_CASE_CODE", "message": "..."}}`
- Use correct HTTP status codes: 200, 201, 400, 401, 403, 404, 409, 422, 500. Never return 200 with an error message.
- Validate all input through schemas before any business logic runs. Never trust data sent by the client.
- Authentication: short-lived JWT with a refresh token. Every protected route uses the shared `@login_required` decorator.
- Secrets (keys, DB URL, JWT secret) come from environment variables only. Never commit `.env` files. Never hardcode secrets.
- Never use `debug=True` in production. Configure logging so it never prints health data or passwords.
- Run migrations with Flask-Migrate (Alembic). Never change tables by hand.
- Every change to calorie, goal, or compensation logic must come with a test in `tests/`.

## Food Database
- Table `food_items`, one row per food *state*:
  - `id`, `base_food_id` (links raw/cooked rows of the same food), `name_ar`, `name_en`, `category`
  - `state`: `"raw"` | `"cooked"` | `"na"` (use `"na"` for foods whose weight doesn't meaningfully change, e.g. fruit, dairy, bread)
  - `kcal_per_100g`, `protein_g`, `carbs_g`, `fat_g`
  - `verification_status`: `"verified"` | `"user_submitted"`
  - `source`, `updated_at`
  - `common_portions`: `[{label_ar, label_en, grams}]`
- Do not add an automatic raw-to-cooked conversion factor. Store each state as its own verified row instead — conversion factors vary too much by cooking method (boiled, fried, grilled) for the MVP.
- User-submitted items are never shown to other users until reviewed.
- Seed the database first with the ~30-50 foods whose weight changes most when cooked (rice, pasta, lentils, fava beans, chicken, red meat, potatoes), both states included. Expand the rest of the database gradually based on real usage.

## Logging (daily meal records)
- "Food Database" above is a catalog only — what a food item costs in calories/macros. A separate table, `meal_logs`, records what the user actually ate. The goals engine, the weekly report, and the compensation logic all read from `meal_logs`, never from `food_items` directly.
- Table `meal_logs`:
  - `id`, `user_id`
  - `food_item_id` (nullable — the food may not be in the database yet)
  - `custom_name` (nullable — free-text name if the user typed something not in the database)
  - `weight_grams`
  - `state_logged`: `"raw"` | `"cooked"` | `"na"`
  - `meal_type`: `"breakfast"` | `"lunch"` | `"dinner"` | `"snack"`
  - `kcal`, `protein_g`, `carbs_g`, `fat_g` — a snapshot computed and stored at log time. Never recompute these from `food_items` later: if a food's stored values are corrected afterward, past logs must stay exactly as they were, or a user's weekly history would silently change under them.
  - `logged_at` (when the user actually ate it — can differ from `created_at`)
  - `created_at`
  - `source`: `"manual"` | `"from_plan"`
  - `plan_meal_id` (nullable — set when logged from the user's meal plan)
  - `log_date` (the user's local calendar day) and `client_uuid` (idempotent offline retries)
- A custom food needs per-100 g values from the user; it is stored as a private `user_submitted` food so the server can compute the snapshot.
- Required endpoints:
  - `POST /api/v1/logs` — log a meal
  - `GET /api/v1/logs?date=YYYY-MM-DD` — a day's logs and totals
  - `GET /api/v1/logs/weekly?week=...` — weekly totals; this is what the weekly report and the overeating-compensation service read from
- `kcal`/macros on a log row are always computed server-side from `weight_grams` and the food item's per-100g values at the moment of logging. Never trust kcal/macro numbers sent directly from the client.

## Product Safety Rules (Critical)
- Minimum safe daily calories: the goal can never go below the floor defined by the `goals` service for each group (women, men, teenagers). Never hardcode this number inside a route or the UI.
- Weekly weight-loss rate is capped by a value in configuration. Never exceed it.
- Overeating compensation spreads the correction over at most 3 to 4 days and never pushes calories below the minimum floor.
- Ages 13-17 get maintenance calories only and are never given calorie reductions. Under 13 is not allowed.
- No calorie deficit when BMI is under 18.5.
- Any suggested adjustment (compensation, meal swap applied to a plan) requires explicit user approval before it is saved.

## Testing and Verification Before Finishing Any Task
- Flutter: `flutter analyze`, then `flutter test`.
- Python: `ruff check .`, then `pytest`.
- A task is not done if any of these fail.
- Write service tests before route tests. Calorie math, meal swap matching, and compensation logic each need their own test cases.

## Communication and Code Style
- Code comments in English. User-visible text in Arabic and English through `l10n`.
- Be concise: explain changes in two or three sentences. Do not repeat full code in replies unless asked.
- Do not invent endpoints or fields that are not in the schemas. If something new is needed, add it to the schema first, then to the route.
- Do not build anything listed under "Out of scope for now" above without being asked explicitly.