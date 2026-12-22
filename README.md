# To Do List (`appdevelopment_2`)

A lightweight Flutter to-do list app for adding, viewing, and deleting tasks across Android, iOS, and Web.

## Features

- **Add tasks** via the `"Enter a Task"` text field and the rounded **Add** button.
- **View tasks** in a scrollable list (`ListView.builder`).
- **Delete tasks** individually using the red trash icon (`Icons.delete`) next to each item.
- **Custom typography** featuring the `gtafont` font (`assets/fonts/gtafont.otf`) on the centered `"TO DO LIST"` app bar.

## Tech Stack & Dependencies

- **Flutter** (`>=3.47.0` per `pubspec.lock`)
- **Dart** (`^3.14.3`)
- **Packages:**
  - `material_ui: ^1.1.0` (UI framework imported in `lib/main.dart`)
  - `flutter_lints: ^6.0.0` (static analysis rules via `analysis_options.yaml`)
- **Version:** `0.1.0+1`
- **Target Platforms:** Android, iOS, Web

## Project Structure

```text
.
├── android/                # Android platform configuration (label: appdevelopment_2)
├── assets/
│   └── fonts/
│       └── gtafont.otf     # Custom font used in the AppBar title
├── ios/                    # iOS platform configuration (display name: Appdevelopment 2)
├── lib/
│   └── main.dart           # Main entry point and MainApp widget
├── web/                    # Web entry files (index.html, manifest.json, icons)
├── analysis_options.yaml   # Linting configuration (flutter_lints)
├── pubspec.yaml            # Dependencies, SDK constraints, and font assets
└── README.md
```

## Getting Started

### Prerequisites

- Flutter SDK `>=3.47.0` (with Dart SDK `>=3.14.3 <4.0.0`)
- A connected device, emulator, or web browser (e.g., Chrome)

### Installation & Running

```bash
# Fetch dependencies
flutter pub get

# Run the app on your connected device or emulator
flutter run

# Run on the web (Chrome)
flutter run -d chrome
```

### Static Analysis

```bash
flutter analyze
```

### Building

```bash
flutter build apk    # Android
flutter build ios    # iOS
flutter build web    # Web
```

## How It Works

All app logic lives in `MainApp` (`lib/main.dart`), a single `StatefulWidget`:

- Tasks are stored in an in-memory `List<String>` named `tasklist`.
- A `TextEditingController` (`textController`) manages the `"Enter a Task"` input field.
- Pressing the **Add** `MaterialButton` appends `textController.text` to `tasklist` inside `setState` and clears the text field.
- A `Flexible` `ListView.builder` renders each task row alongside a delete `MaterialButton` (`Icons.delete`) that removes the item by index via `tasklist.removeAt(index)`.

## Current Limitations & Notes

- **No persistence:** Tasks are kept in memory only and reset when the app is restarted.
- **No input validation or empty state:** Empty/whitespace entries can be added, there is no keyboard submit handler (`onSubmitted`), and an empty list renders blank space instead of a placeholder message.
- **No completion or editing:** Tasks can currently only be added and deleted.
- **Minor cleanup opportunities in `lib/main.dart`:** `displayText` is declared but unused, `textController` is not disposed in `dispose()`, and `MainApp` omits a `const` constructor with `super.key`.
- **No automated tests:** There is currently no `test/` directory.
