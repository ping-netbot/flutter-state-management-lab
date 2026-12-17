import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../state/counter_cubit.dart';
import 'count_card.dart';
import 'counter_buttons.dart';
import 'milestone_snack.dart';

class CubitLabScreen extends StatelessWidget {
  const CubitLabScreen({super.key});
  @override
  Widget build(BuildContext context) => BlocListener<CounterCubit, int>(
    // Warn when entering the negative range, not on every tap below zero.
    listenWhen: (before, next) => before >= 0 && next < 0,
    listener: (context, count) => showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Below zero'),
        content: Text('The counter entered the negative range at $count.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    ),
    child: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Cubit counter',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        const Text(
          'BlocBuilder reads the value. BlocListener and BlocConsumer handle feedback.',
        ),
        const SizedBox(height: 24),
        BlocBuilder<CounterCubit, int>(
          builder: (context, count) =>
              CountCard(count: count, label: 'BLOCBUILDER  /  CUBIT COUNTER'),
        ),
        const SizedBox(height: 16),
        CounterButtons(
          increment: context.read<CounterCubit>().increment,
          decrement: context.read<CounterCubit>().decrement,
        ),
        const SizedBox(height: 25),
        BlocConsumer<CounterCubit, int>(
          listenWhen: (_, next) => next.abs() == 10,
          listener: (context, count) =>
              showMilestoneSnack(context, 'Milestone reached: $count'),
          builder: (context, count) => Text(
            'BlocConsumer sees $count. Milestones: 10 and -10.',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
  );
}
