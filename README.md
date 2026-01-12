# Flutter TODO App

A production-ready Flutter TODO application built using BLoC, offline-first architecture, global error handling, crash recovery, and basic security checks.

---

## Features

- CRUD operations (Add / Update / Delete TODOs)
- BLoC state management
- Dummy API integration
- Offline storage using Sqflite
- Global error handling 
- Error handling
- Global crash handling with recovery screen
- Root / Jailbreak detection
- Flutter-only flavor support (Dev / QA / Prod)

---

## Tech Stack

- Flutter (Material)
- flutter_bloc
- sqflite
- http
- Clean Architecture (feature-based)

## Project Structure
lib/
├── main.dart
├── main_dev.dart
├── main_qa.dart
├── main_prod.dart
├── main_staging.dart
├── app.dart
├── core/
│ ├── config/
│ ├── crash/
│ ├── security/
│ └── database/
├── features/
│ └── todo/
│ └── ├── bloc/
│ └── ├── data/
│ └── ├── ├── local/
│ └── └── ├── models/
│ └── └── ├── remote/
│ └── └── └── repository/
│ └── └── presentation/
│ └── ├── ├── screens/
│ └── └── └── widgets/


## Setup

1. Install Flutter (latest stable)
2. Verify setup:
bash
flutter doctor
 
## Development
flutter run -t lib/main_dev.dart
## QA
flutter run -t lib/main_qa.dart
## Staging
flutter run -t lib/main_staging.dart
## Production
flutter run --release

## API Details

Base URL: https://dummyjson.com


## Build APK 
flutter build apk --release

## Notes

main.dart is the production entry point

