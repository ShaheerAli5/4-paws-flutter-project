# 4-Paws — Pet Event App

A Flutter prototype for a pet-show experience, with welcome, sign-in and sign-up screens and a home screen showcasing pet events.

## Features

- Pet-show event cards and event information
- Sign-in, sign-up and splash screen navigation
- Custom responsive mobile layouts and bundled image assets

## Technology stack

Flutter · Dart

## Getting started

### Prerequisites

- Flutter SDK and Dart compatible with [the project manifest](pubspec.yaml) (Dart constraint: `^3.7.0`).
- A supported device/emulator and the required platform development tools.

### Run locally

```bash
git clone https://github.com/ShaheerAli5/4-paws-flutter-project.git
cd 4-paws-flutter-project
flutter pub get
flutter run
```

### Development checks

```bash
flutter analyze
flutter test
```

## Code overview

- [`lib/main.dart`](lib/main.dart)
- [`lib/screens/`](lib/screens/)
- [`assets/`](assets/)

## Project status

A UI-focused prototype. The manifest does not declare an authentication backend; event and login screens should not be treated as a live service.

Setup commands are provided as a development guide; a build or live deployment has not been verified as part of this documentation update.
