# Error reporting & logging

This project includes an error reporting scaffold using Sentry and runtime logging control.

- Sentry is initialized via `ErrorReporting.initialize` (in `lib/core/services/error_reporting.dart`).
- To enable Sentry, set the `SENTRY_DSN` environment variable at build/run time. By default the DSN is read from the environment variable `SENTRY_DSN`.
- Users can opt-out of reporting; preference is stored under `error_reporting_enabled` in `SharedPreferences`.

Runtime logging

- Use `log.setLevel(Level.debug)` to increase verbosity at runtime.
- The `AppLogger` exposes `log.i`, `log.d`, `log.e`, etc.

Token storage

- Simple token storage is provided at `lib/core/services/token_storage.dart`.
- Use `TokenStorage.saveToken(token)` and `TokenStorage.readToken()` to persist an auth token; `ApiService`'s auth interceptor automatically injects the token into `Authorization` header.
