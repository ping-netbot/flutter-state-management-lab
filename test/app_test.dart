import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:counter_lab/counter_app.dart';

final fontPath = Platform.environment['LAB_FONT'];
Future<void> start(WidgetTester tester) async {
  tester.view.physicalSize = const Size(430, 810);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  if (fontPath case final path?) {
    final font = FontLoader('LabSans')
      ..addFont(
        Future.value(ByteData.sublistView(File(path).readAsBytesSync())),
      );
    await font.load();
  }
  await tester.pumpWidget(
    CounterApp(fontFamily: fontPath == null ? null : 'LabSans'),
  );
  await tester.pumpAndSettle();
}

Future<void> taps(WidgetTester tester, String button, int times) async {
  for (var i = 0; i < times; i++) {
    await tester.tap(find.text(button));
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

Future<void> image(WidgetTester tester, String name) async {
  if (fontPath != null) {
    await expectLater(
      find.byType(CounterApp),
      matchesGoldenFile('../docs/$name.png'),
    );
  }
}

void main() {
  testWidgets('Event counter, dark theme and Listener message', (tester) async {
    await start(tester);
    await tester.tap(find.text('Light theme'));
    await tester.pumpAndSettle();
    await taps(tester, 'Increase', 2);
    expect(find.text('Dark theme'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    await image(tester, '01-event-blocs');
    await taps(tester, 'Increase', 1);
    expect(find.text('Listener: count reached 3.'), findsOneWidget);
    await image(tester, '02-listener-snack');
    await taps(tester, 'Increase', 2);
    expect(find.text('5'), findsOneWidget);
    expect(find.text('Consumer: count reached 5.'), findsOneWidget);
    await image(tester, '03-builder-and-consumer');
  });
  testWidgets('Cubit warns when crossing zero and reports -10', (tester) async {
    await start(tester);
    await tester.tap(find.text('Cubit'));
    await tester.pumpAndSettle();
    await taps(tester, 'Decrease', 1);
    expect(find.text('Below zero'), findsOneWidget);
    await image(tester, '04-negative-dialog');
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await taps(tester, 'Decrease', 9);
    expect(find.text('-10'), findsOneWidget);
    expect(find.text('Milestone reached: -10'), findsOneWidget);
    expect(find.text('Below zero'), findsNothing);
    await image(tester, '05-negative-milestone');
  });
  testWidgets('Cubit reports +10', (tester) async {
    await start(tester);
    await tester.tap(find.text('Cubit'));
    await tester.pumpAndSettle();
    await taps(tester, 'Increase', 10);
    expect(find.text('10'), findsOneWidget);
    expect(find.text('Milestone reached: 10'), findsOneWidget);
    await image(tester, '06-positive-milestone');
  });
}
