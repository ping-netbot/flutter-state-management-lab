import 'package:flutter_test/flutter_test.dart';
import 'package:counter_lab/state/counter_bloc.dart';
import 'package:counter_lab/state/counter_event.dart';
import 'package:counter_lab/state/theme_bloc.dart';
import 'package:counter_lab/state/theme_event.dart';
import 'package:counter_lab/state/counter_cubit.dart';

void main() {
  test('CounterBloc handles increments and decrements', () async {
    final bloc = CounterBloc();
    final seen = expectLater(bloc.stream, emitsInOrder([1, 0, -1]));
    bloc.add(CounterEvent.increment);
    bloc.add(CounterEvent.decrement);
    bloc.add(CounterEvent.decrement);
    await seen;
    await bloc.close();
  });
  test('ThemeBloc toggles both directions', () async {
    final bloc = ThemeBloc();
    final seen = expectLater(bloc.stream, emitsInOrder([true, false]));
    bloc.add(ThemeEvent.toggle);
    bloc.add(ThemeEvent.toggle);
    await seen;
    await bloc.close();
  });
  test('CounterCubit exposes direct commands', () async {
    final cubit = CounterCubit();
    cubit.decrement();
    expect(cubit.state, -1);
    cubit.increment();
    expect(cubit.state, 0);
    await cubit.close();
  });
}
