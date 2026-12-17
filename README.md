# 15268 | State Management Lab

```sh
flutter pub get
flutter run -d chrome
flutter analyze
flutter test
```

- **Event BLoCs**: `CounterBloc` handles increment/decrement events and `ThemeBloc` switches between light and dark. `BlocBuilder` redraws the count, `BlocListener` shows a SnackBar at 3, and `BlocConsumer` shows both state and a SnackBar at 5.
- **Cubit**: `CounterCubit` exposes direct commands. `BlocProvider` supplies it; buttons call it through `context.read`. `BlocBuilder` shows its count; a listener displays a dialog when crossing from nonnegative to negative, not on each further negative tap. The consumer displays a SnackBar at +10 and -10.

`docs/` contains six images rendered from the actual Flutter widget tests and the raw analyzer/test output. The screenshots show the two BLoCs, the listener, builder and consumer, the negative dialog and both milestones. They are test-renderer captures, not physical-device screenshots. To compare the images as golden assertions, set `LAB_FONT` to a DejaVuSans.ttf path.
