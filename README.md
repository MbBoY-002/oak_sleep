# Oak Sleep – Flutter front end

This is the Flutter/Dart implementation of the ten screens in the supplied Oak Sleep Figma Make prototype. The original App.tsx was used as the reference for screen structure, text, mock values and colour tokens. The Android system status bar replaces the mock iPhone shell. Standard Flutter icons, native controls and the default Android font approximate the prototype SVG icons and Inter typography. Layouts are scrollable on smaller screens. Auto Sleep retains the bottom navigation for easier access.

## Android Studio setup

Install Flutter SDK and the Flutter and Dart Android Studio plugins. Extract this ZIP and open its inner folder in Android Studio. In the terminal, run:

```
flutter create --platforms=android --project-name oak_sleep .
flutter pub get
flutter run
```

The first command creates Android-specific build files using your local Flutter SDK. Do not use `--overwrite`. If a sample counter widget test is generated, remove that sample test because this app does not have a counter. Run `flutter analyze` to check the source. The Flutter SDK is not available in the authoring environment; this project has not been compiled or emulator-tested.

## Understanding the files

- main.dart: entry point and named routes
- app_theme.dart: Figma colours and theme
- screens/: ten prototype screens plus main_screen.dart, which manages the five navigation tabs
- widgets/common.dart: shared cards, labels, logo, buttons and helper widgets
- widgets/auth_field.dart: reusable input with password visibility

All values are demo data. Login and signup navigate to the dashboard without authenticating. Do not enter real passwords. Device search and selection, power, temperature, turbo, scheduling and settings are UI simulations; there is no actual device connection, camera, notification, learning algorithm, cloud service or database. Report data is fixed as in the prototype, and changing the period or temperature unit changes only the selection. No data is persisted after restarting. Individual screens use simple setState, named routes, basic lists and standard Flutter widgets. No external packages are required.
