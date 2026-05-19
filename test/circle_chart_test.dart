import 'package:circle_chart/circle_chart.dart';
import 'package:circle_chart/circle_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders with null-safe defaults', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(
          child: CircleChart(
            progressNumber: 4,
            maxNumber: 10,
          ),
        ),
      ),
    );

    expect(find.byType(CircleChart), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is CustomPaint && widget.painter is CirclePainter,
      ),
      findsOneWidget,
    );
  });

  testWidgets('renders overlay children', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(
          child: CircleChart(
            progressNumber: 4,
            maxNumber: 10,
            children: <Widget>[
              Icon(Icons.arrow_upward),
              Text('Circle chart'),
            ],
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.arrow_upward), findsOneWidget);
    expect(find.text('Circle chart'), findsOneWidget);
  });
}
