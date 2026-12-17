import 'package:flutter_bloc/flutter_bloc.dart';

import 'theme_event.dart';

// A second event-based BLoC owns a boolean instead of an integer.
class ThemeBloc extends Bloc<ThemeEvent, bool> {
  ThemeBloc() : super(false) {
    on<ThemeEvent>((event, emit) => emit(!state));
  }
}
