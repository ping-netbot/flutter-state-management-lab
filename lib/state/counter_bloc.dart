import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_event.dart';

// Event-based BLoC: translating named events into the next integer state.
class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) {
    on<CounterEvent>(
      (event, emit) => emit(switch (event) {
        CounterEvent.increment => state + 1,
        CounterEvent.decrement => state - 1,
      }),
    );
  }
}
