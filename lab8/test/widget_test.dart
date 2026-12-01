import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab8/calculator_brain.dart';
import 'package:lab8/main.dart';

void main() {
  test('underweight BMI calculation is classified correctly', () {
    final calculator = CalculatorBrain(height: 170, weight: 50);

    expect(calculator.calculateBMI().toStringAsFixed(1), '17.3');
    expect(calculator.getResult(), 'UNDERWEIGHT');
  });

  test('normal BMI calculation is classified correctly', () {
    final calculator = CalculatorBrain(height: 170, weight: 70);

    expect(calculator.calculateBMI().toStringAsFixed(1), '24.2');
    expect(calculator.getResult(), 'NORMAL');
  });

  test('overweight BMI calculation is classified correctly', () {
    final calculator = CalculatorBrain(height: 170, weight: 80);

    expect(calculator.calculateBMI().toStringAsFixed(1), '27.7');
    expect(calculator.getResult(), 'OVERWEIGHT');
  });

  testWidgets('input page shows BMI controls', (tester) async {
    await tester.pumpWidget(const BMICalculatorApp());

    expect(find.text('BMI CALCULATOR'), findsOneWidget);
    expect(find.text('MALE'), findsOneWidget);
    expect(find.text('FEMALE'), findsOneWidget);
    expect(find.byType(Slider), findsOneWidget);
    expect(find.text('CALCULATE'), findsOneWidget);
  });

  testWidgets('calculate opens the results page', (tester) async {
    await tester.pumpWidget(const BMICalculatorApp());

    await tester.ensureVisible(find.text('CALCULATE'));
    await tester.tap(find.text('CALCULATE'));
    await tester.pumpAndSettle();

    expect(find.text('Your Result'), findsOneWidget);
    expect(find.text('RE-CALCULATE'), findsOneWidget);
  });
}
