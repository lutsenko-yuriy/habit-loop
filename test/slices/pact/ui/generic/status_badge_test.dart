import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_loop/theme/widgets/status_badge.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  testWidgets('renders text', (tester) async {
    await tester.pumpWidget(wrap(const StatusBadge(text: 'Active', color: Colors.teal)));

    expect(find.text('Active'), findsOneWidget);
  });

  testWidgets('applies color to text style', (tester) async {
    const color = Colors.teal;
    await tester.pumpWidget(wrap(const StatusBadge(text: 'Active', color: color)));

    final text = tester.widget<Text>(find.text('Active'));
    expect(text.style?.color, color);
  });

  testWidgets('uses color with alpha for background', (tester) async {
    const color = Colors.teal;
    await tester.pumpWidget(wrap(const StatusBadge(text: 'Active', color: color)));

    final container = tester.widget<Container>(find.descendant(
      of: find.byType(StatusBadge),
      matching: find.byType(Container),
    ));
    final decoration = container.decoration as BoxDecoration;
    expect(decoration.color, color.withValues(alpha: 0.15));
  });

  Future<double> textHeight(WidgetTester tester, {double? width, double scale = 1}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: Scaffold(
            body: Builder(
              builder: (context) => Align(
                alignment: Alignment.topLeft,
                child: StatusBadge(
                  text: 'Completed',
                  color: Colors.green,
                  width: width == null ? null : StatusBadge.widestOf(context, ['Completed']),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return tester.getSize(find.text('Completed')).height;
  }

  testWidgets('pinned width follows the text scale so the label never wraps (HAB-512)', (tester) async {
    final single = await textHeight(tester, scale: 1.5);
    expect(await textHeight(tester, width: 1, scale: 1.5), single);
  });

  testWidgets('badge grows past a too-narrow pinned width instead of wrapping (HAB-512)', (tester) async {
    await tester.pumpWidget(wrap(const Align(
      alignment: Alignment.topLeft,
      child: StatusBadge(text: 'Completed', color: Colors.green, width: 40),
    )));
    final narrow = tester.getSize(find.text('Completed')).height;
    await tester.pumpWidget(wrap(const Align(
      alignment: Alignment.topLeft,
      child: StatusBadge(text: 'Completed', color: Colors.green),
    )));
    expect(narrow, tester.getSize(find.text('Completed')).height);
  });
}
