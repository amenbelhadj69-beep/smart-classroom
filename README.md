# Smart Classroom

A system to monitor how a classroom is used and how comfortable it is. Designed during a one-month training at FabLab Cité Khadhra (Association Jeunes Science). The university has validated the concept; building it is the next step.

> **Status: concept.** Nothing has been built or tested yet. A prototype will be shared once it is working.

## Design

- **People counting:** two PIR sensors at the door. The order in which they trigger tells whether someone is coming in or going out, so the system keeps a live count of people in the room.
- **Climate:** a sensor measures temperature and humidity.
- **Backend:** Firebase stores the data and keeps the app in sync.
- **Comfort model (planned):** combines the number of people, the temperature and the humidity into a comfort level, and suggests actions such as opening a window or turning on the AC.
- **Dashboard:** a Flutter app shows the room's occupancy, conditions and comfort, with a log of entries and exits.

## Takeaway

Decide what to measure and why before touching any hardware. For example, one PIR sensor only tells you that someone moved; you need two to know the direction.

## Tech

IoT, embedded systems, Flutter, Firebase.

## Acknowledgements

Thanks to the FabLab team for the training.

## What is in this repository

| Folder | Content |
|---|---|
| `app/` | Flutter dashboard reading live values from Firebase |
| `hardware/classroom_node/` | ESP32 sketch: two PIR sensors, DHT22, people count, sends to Firebase |
| `docs/`, `firebase/` | Data flow and Firebase setup |
| `ml/` | Comfort model (still to do) |

This is early code: the app has a basic screen test, and the full system has not been validated in a classroom. The entries and exits log is still to do.
