# MediQueue

A student prototype with a Flutter client and FastAPI routes for appointments, hospitals and emergency requests. Use isolated test accounts and synthetic records. This project has no verified live dispatch integration.

## Backend

Use a Python virtual environment. From `backend`, run the following commands.

```sh
python -m pip install -r requirements.txt
python -m uvicorn app.main:app --port 8000
```

Before starting the server set SUPABASE_URL and SUPABASE_KEY in your local environment. Review the root environment template for other settings. The application expects an existing Supabase project and tables. A full database bootstrap is missing. GET / checks that the API starts. It does not test booking, dispatch or database policies.

## Mobile app

From `mobile_app`, run `flutter pub get` and `flutter test`. For a development build, provide the project URL and the **publishable client key** using shell environment variables. Never put a privileged service key in Flutter.

```sh
flutter run --dart-define=SUPABASE_URL="$SUPABASE_URL" --dart-define=SUPABASE_ANON_KEY="$SUPABASE_ANON_KEY"
```

The Android emulator uses 10.0.2.2 on port 8000. Web and desktop default to localhost. On a physical device, provide a reachable backend origin with `--dart-define=API_BASE_URL=...`. Keep the /api/v1 prefix out of that setting. The service classes append route paths.

CI tests configuration and compiles backend Python sources. Device permissions, database setup, service credentials and end-to-end behavior still need separate verification.
