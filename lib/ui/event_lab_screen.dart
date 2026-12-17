import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../state/counter_bloc.dart';
import '../state/counter_event.dart';
import '../state/theme_bloc.dart';
import '../state/theme_event.dart';
import 'count_card.dart';
import 'counter_buttons.dart';
import 'milestone_snack.dart';

class EventLabScreen extends StatelessWidget {
  const EventLabScreen({super.key});
  @override
  Widget build(BuildContext context) => BlocListener<CounterBloc, int>(
    listenWhen: (_, next) => next == 3,
    listener: (context, _) =>
        showMilestoneSnack(context, 'Listener: count reached 3.'),
    child: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Event BLoC lab',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        const Text(
          'CounterBloc handles integer events. ThemeBloc toggles the app appearance.',
        ),
        const SizedBox(height: 18),
        BlocBuilder<ThemeBloc, bool>(
          builder: (context, dark) => SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(dark ? 'Dark theme' : 'Light theme'),
            subtitle: const Text('ThemeBloc'),
            value: dark,
            onChanged: (_) => context.read<ThemeBloc>().add(ThemeEvent.toggle),
          ),
        ),
        const SizedBox(height: 14),
        BlocBuilder<CounterBloc, int>(
          builder: (context, count) =>
              CountCard(count: count, label: 'BLOCBUILDER  /  EVENT COUNTER'),
        ),
        const SizedBox(height: 16),
        CounterButtons(
          increment: () =>
              context.read<CounterBloc>().add(CounterEvent.increment),
          decrement: () =>
              context.read<CounterBloc>().add(CounterEvent.decrement),
        ),
        const SizedBox(height: 25),
        BlocConsumer<CounterBloc, int>(
          listenWhen: (_, next) => next == 5,
          listener: (context, _) =>
              showMilestoneSnack(context, 'Consumer: count reached 5.'),
          builder: (context, count) => Text(
            'BlocConsumer sees $count. Try 5 for its SnackBar.',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
  );
}
