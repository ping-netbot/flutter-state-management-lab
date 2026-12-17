import 'package:material_ui/material_ui.dart';

class CountCard extends StatelessWidget {
  const CountCard({super.key, required this.count, required this.label});
  final int count;
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.secondaryContainer,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        Semantics(
          liveRegion: true,
          child: Text(
            '$count',
            key: const Key('count-value'),
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
      ],
    ),
  );
}
