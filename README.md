# Flutter State Management Examples

A Flutter project for exploring four popular state management approaches:

- **GetX**
- **BLoC**
- **Cubit**
- **Riverpod**

Each approach has its own example area under `lib/`, so you can compare how state, events or
actions, and UI updates are organized.

## Project structure

```text
lib/
├── bloc_learning/
│   ├── bloc/
│   ├── model/
│   └── screens/
├── common/
│   └── app_button.dart
├── cubit_learning/
│   ├── cubit/
│   └── screen/
├── getx_learning/
│   ├── bindings/
│   ├── controllers/
│   ├── screens/
│   └── services/
├── riverpod_learning/
│   ├── models/
│   ├── providers/
│   └── screens/
└── main.dart
```

## Run an example

Install the Flutter SDK, fetch the project's dependencies, and launch the app:

```sh
flutter pub get
flutter run
```

The project starts the Riverpod example by default. To try a different implementation, open
`lib/main.dart` and select the app you want to launch:

```dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServices();

  // Uncomment one app entry point to run that example.
  // runApp(const GetxApp());
  // runApp(const BlocApp());
  // runApp(const CubitApp());
  runApp(const RiverPodApp());
}
```

Comment out the current `runApp` line and uncomment exactly one of the other app entry points. Keep
`initServices()` in place if the selected example depends on the project's service initialization.

## Examples at a glance

| Approach | Example location         | Typical building blocks                      |
|----------|--------------------------|----------------------------------------------|
| GetX     | `lib/getx_learning/`     | Bindings, controllers, services, and screens |
| BLoC     | `lib/bloc_learning/`     | BLoC, model, and screens                     |
| Cubit    | `lib/cubit_learning/`    | Cubit and screen                             |
| Riverpod | `lib/riverpod_learning/` | Providers, models, and screens               |

## Notes

- The screenshot and entry-point snippet indicate the folder layout and app entry points documented
  above; see the source code for each example's exact behavior.
- Use the dependency versions declared in `pubspec.yaml` for this project.
