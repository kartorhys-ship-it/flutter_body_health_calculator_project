import 'package:flutter/material.dart';
import 'package:flutter_body_health_calculator_project/main.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> openApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(const BodyHealthApp());
  expect(find.byType(CircularProgressIndicator), findsOneWidget);
  await tester.pump(const Duration(milliseconds: 1201));
  await tester.pumpAndSettle();
  expect(
    find.textContaining(
      'Created by Chadil Bumrungpong , Student ID : 6819110013',
    ),
    findsOneWidget,
  );
}

Future<void> tapText(WidgetTester tester, String label) async {
  final button = find.text(label).first;
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('BMI validates input, calculates and clears the form', (
    tester,
  ) async {
    await openApp(tester);
    await tapText(tester, 'BMI');
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '0');
    await tester.enterText(fields.at(1), '175');
    await tapText(tester, 'คำนวณ BMI');
    expect(find.text('กรอกตัวเลขมากกว่า 0'), findsOneWidget);

    await tester.enterText(fields.at(0), '70,0');
    await tapText(tester, 'คำนวณ BMI');
    expect(find.text('22.86'), findsOneWidget);
    expect(find.text('น้ำหนักสมส่วน'), findsOneWidget);

    await tapText(tester, 'ล้างข้อมูล');
    expect(find.text('0.00'), findsOneWidget);
    expect(find.text('70,0'), findsNothing);
    expect(find.text('175'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('BMR recalculates for both sexes and resets', (tester) async {
    await openApp(tester);
    await tapText(tester, 'BMR');
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '70');
    await tester.enterText(fields.at(1), '175');
    await tester.enterText(fields.at(2), '30.5');
    await tapText(tester, 'คำนวณ BMR');
    expect(find.text('กรอกอายุเป็นจำนวนเต็มมากกว่า 0'), findsOneWidget);

    await tester.enterText(fields.at(2), '30');
    await tapText(tester, 'คำนวณ BMR');
    expect(find.text('1695.67'), findsOneWidget);
    expect(find.text('kcal/day'), findsOneWidget);

    await tapText(tester, 'หญิง');
    expect(find.text('0.00'), findsOneWidget);
    await tapText(tester, 'คำนวณ BMR');
    expect(find.text('1507.13'), findsOneWidget);

    await tapText(tester, 'About');
    await tapText(tester, 'BMR');
    expect(find.text('1507.13'), findsOneWidget);
    await tapText(tester, 'ล้างข้อมูล');
    expect(find.text('0.00'), findsOneWidget);
    expect(find.text('30'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
