import 'package:material_ui/material_ui.dart';

import 'event_lab_screen.dart';
import 'cubit_lab_screen.dart';

class LabHome extends StatelessWidget {
  const LabHome({super.key});
  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 2,
    child: Scaffold(
      appBar: AppBar(
        title: const Text('State Management Lab'),
        bottom: const TabBar(
          tabs: [
            Tab(text: 'Event BLoCs'),
            Tab(text: 'Cubit'),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: const TabBarView(
            children: [EventLabScreen(), CubitLabScreen()],
          ),
        ),
      ),
    ),
  );
}
