import 'package:material_ui/material_ui.dart';

class CounterButtons extends StatelessWidget {
  const CounterButtons({
    super.key,
    required this.increment,
    required this.decrement,
  });
  final VoidCallback increment, decrement;
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 12,
    runSpacing: 8,
    alignment: WrapAlignment.center,
    children: [
      OutlinedButton(onPressed: decrement, child: const Text('Decrease')),
      FilledButton(onPressed: increment, child: const Text('Increase')),
    ],
  );
}
