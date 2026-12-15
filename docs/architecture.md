# Architecture

1. An ESP32 reads two PIR sensors (GPIO 18 and 19) and a DHT22 (GPIO 21).
2. If both PIR sensors trigger within 1.5 seconds, the order gives the direction: PIR 1 first adds a person, PIR 2 first removes one.
3. Every 7 seconds, the ESP32 writes the people count, temperature and humidity to the Firebase Realtime Database.
4. The Flutter app listens to the same data and updates the dashboard live.

Planned: a comfort model that writes `room_state`, and a log of entries and exits.
