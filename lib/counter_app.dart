import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'state/counter_bloc.dart';
import 'state/counter_cubit.dart';
import 'state/theme_bloc.dart';
import 'ui/lab_home.dart';

class CounterApp extends StatelessWidget {
  const CounterApp({super.key, this.fontFamily});
  final String? fontFamily;
  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => CounterBloc()),
      BlocProvider(create: (_) => CounterCubit()),
      BlocProvider(create: (_) => ThemeBloc()),
    ],
    child: BlocBuilder<ThemeBloc, bool>(
      builder: (context, dark) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'State Management Lab',
        theme: ThemeData(
          colorSchemeSeed: const Color(0xff216052),
          brightness: Brightness.light,
          fontFamily: fontFamily,
        ),
        darkTheme: ThemeData(
          colorSchemeSeed: const Color(0xff216052),
          brightness: Brightness.dark,
          fontFamily: fontFamily,
        ),
        themeMode: dark ? ThemeMode.dark : ThemeMode.light,
        home: const LabHome(),
      ),
    ),
  );
}
