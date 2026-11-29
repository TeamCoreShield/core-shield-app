# Core Shield

Core Shield is a Flutter app for exploring coral reef locations, viewing sample
environmental readings, and learning about reef conservation.

## Design system

The shared palette and dark theme live in `lib/theme/app_theme.dart`. Montserrat
is used for headings and Inter for body text; both fonts are bundled locally.
Color and font tokens are centralized so visual updates stay consistent across
screens.

## Structure and object-oriented design

- **Encapsulation:** interactive state is kept in each screen's `State` class,
  and immutable model classes hold reef and fact data.
- **Inheritance:** screens and reusable UI components extend Flutter widget
  classes; `TemperatureChartPainter` extends `CustomPainter`.
- **Polymorphism:** widgets override `build`, and the custom painter overrides
  `paint` to provide the app-specific chart.

## Run and test

```shell
flutter pub get
flutter run
flutter test
```
