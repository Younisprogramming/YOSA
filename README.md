# YOSA (يوس)

Nutrition tracking with item-level calorie rebalancing. `app/` is the Flutter client and `server/` is the Flask API.

## Run the server

```powershell
cd server
.venv\Scripts\python.exe dev.py
```

This starts a bundled PostgreSQL, applies migrations, loads the food data and serves `http://127.0.0.1:5000`. Stop it with Ctrl+C. To check it, open <http://127.0.0.1:5000/api/v1/health>.

First-time setup on a new machine (Python 3.12; the bundled PostgreSQL package has no newer builds):

```powershell
cd server
py -3.12 -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
```

To unlock Premium for a test user, keep the server running and point the command at its database: set `APP_ENV=development` and `DATABASE_URL`, then run `flask --app wsgi grant-premium <user_id>`.

In production, run `wsgi:app` behind a WSGI server with `DATABASE_URL` and `JWT_SECRET_KEY` set.

## Run the app

Start the server first. Flutter is at `C:\flutter\flutter\bin`; add it and `C:\Program Files\Git\cmd` to your `PATH`.

Browser preview (development only, data is not kept on the device):

```powershell
cd app
flutter run -d edge --web-port 5555
```

The server only accepts browser requests from port 5555. An Android emulator needs Android Studio and works with a plain `flutter run`. A real phone needs `--dart-define=API_BASE_URL=https://your-server`.

## Checks

```powershell
cd server
.venv\Scripts\ruff.exe check .
.venv\Scripts\mypy.exe
.venv\Scripts\python.exe -m pytest

cd ..\app
dart run build_runner build
flutter analyze
flutter test
```

With the server running, `flutter test --dart-define=YOSA_API_URL=http://127.0.0.1:5000` also tests the app against it.

## Food data

`server/seeds/foods.json` is generated from USDA FoodData Central SR Legacy by `server/seeds/build_foods.py`. The values and the constants in `server/app/services/nutrition_config.py` need a nutritionist's review before release.
