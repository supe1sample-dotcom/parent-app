# SafeRide Parent — School Bus Tracking System (Phase 1)

Phase 1 Flutter UI skeleton and interactive prototype for the **Parent App** of the School Bus Tracking System.

## How to Run Locally

1. Ensure Flutter SDK (`>=3.3.0`) and an Android emulator or physical Android device are installed.
2. Fetch dependencies:
   ```bash
   flutter pub get
   ```
3. Run static analysis and widget tests:
   ```bash
   flutter analyze
   flutter test
   ```
4. Launch the app on Android:
   ```bash
   flutter run
   ```

## Files to Modify When Phase 2 API Integration Begins

- `lib/app/app_config.dart` — Populate `apiBaseUrl`, endpoint paths, and pass `API_KEY` / `GOOGLE_MAPS_API_KEY` via `--dart-define`.
- `lib/data/repositories/parent_profile_repository.dart` — Replace `DummyParentProfileRepository` with API client calls.
- `lib/data/repositories/children_repository.dart` — Replace `DummyChildrenRepository` with linked-students API calls.
- `lib/data/repositories/bus_tracking_repository.dart` — Connect live GPS / WebSocket tracking stream.
- `lib/data/repositories/eta_repository.dart` — Connect real ETA calculation endpoint.
- `lib/data/repositories/attendance_repository.dart` — Connect trip attendance history endpoint.
- `lib/data/repositories/stop_selection_repository.dart` — Connect nearby stops & stop assignment endpoint.
- `lib/data/repositories/notifications_repository.dart` — Connect push notifications & per-child alert preferences endpoint.
- `lib/features/bus_details/widgets/demo_tracking_map.dart` — Swap the Phase 1 `CustomPainter` canvas with Google Maps SDK.
