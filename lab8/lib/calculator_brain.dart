import 'dart:math';

class CalculatorBrain {
  CalculatorBrain({required this.height, required this.weight});

  final int height;
  final int weight;

  double calculateBMI() {
    if (height <= 0 || weight <= 0) {
      return 0;
    }

    final double heightInMeters = height / 100;
    return weight / pow(heightInMeters, 2);
  }

  String getResult() {
    final double bmi = calculateBMI();

    if (bmi < 18.5) {
      return 'UNDERWEIGHT';
    }
    if (bmi < 25) {
      return 'NORMAL';
    }
    return 'OVERWEIGHT';
  }

  String getInterpretation() {
    final String result = getResult();

    if (result == 'UNDERWEIGHT') {
      return 'Khuyến khích bổ sung dinh dưỡng hợp lý và duy trì chế độ ăn uống cân bằng.';
    }
    if (result == 'NORMAL') {
      return 'Duy trì chế độ ăn uống lành mạnh và vận động thường xuyên.';
    }
    return 'Khuyến khích vận động thường xuyên và điều chỉnh chế độ ăn uống hợp lý.';
  }
}
