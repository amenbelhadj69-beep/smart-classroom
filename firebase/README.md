# Firebase setup

The project uses the Realtime Database, under the `classroom` node:

| Key | Type | Written by |
|---|---|---|
| `people` | int | ESP32 |
| `temperature` | float | ESP32 |
| `humidity` | float | ESP32 |
| `room_state` | string | comfort model (planned) |

- **App:** run `flutterfire configure` inside `app/` to generate `lib/firebase_options.dart`.
- **ESP32:** copy `hardware/classroom_node/secrets.example.h` to `secrets.h` and fill it in.

Both files are git-ignored. Set database rules that require sign-in before using this outside a test.
