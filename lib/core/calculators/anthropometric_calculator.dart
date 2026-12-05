import 'dart:math';
import '../models/evaluation_models.dart';

class AnthropometricCalculator {
  static EvaluationResult classifyBmi({required double bmi, required int age, required Sex sex}) {
    double lower = 18.6;
    double upper = 24.9;

    if (age >= 10 && age <= 14) {
      upper = sex == Sex.masculino ? 23.4 : 24.4;
    } else if (age == 15) {
      upper = sex == Sex.masculino ? 23.9 : 24.9;
    } else if (age == 16) {
      upper = sex == Sex.masculino ? 24.5 : 24.9;
    } else if (age >= 17) {
      upper = 24.9;
    }

    if (bmi <= lower) return EvaluationResult.deficit;
    if (bmi >= upper + 0.1) return EvaluationResult.excess;
    return EvaluationResult.normal;
  }

  static EvaluationResult classifyPregnancy({
    required double gainedWeight,
    required int gestationalWeek,
  }) {
    const pregnancyLimits = <int, List<double>>{
      13: [0.9, 4.0], 14: [1.1, 4.5], 15: [1.4, 5.0],
      16: [1.8, 5.5], 17: [2.1, 6.2], 18: [2.5, 6.9],
      19: [3.0, 7.5], 20: [3.4, 8.1], 21: [3.8, 8.7],
      22: [4.1, 9.2], 23: [4.5, 9.7], 24: [5.0, 10.2],
      25: [5.2, 10.7], 26: [5.5, 11.2], 27: [5.9, 11.7],
      28: [6.1, 12.2], 29: [6.5, 12.7], 30: [6.7, 13.2],
      31: [7.1, 13.7], 32: [7.2, 14.2], 33: [7.4, 14.5],
      34: [7.5, 14.9], 35: [7.6, 15.2], 36: [7.7, 15.4],
      37: [7.8, 15.6], 38: [7.9, 15.7], 39: [7.9, 15.8],
      40: [7.9, 16.0],
    };

    final limits = pregnancyLimits[gestationalWeek];
    if (limits == null) {
      throw ArgumentError('Semana de embarazo fuera del rango 13 a 40');
    }

    if (gainedWeight <= limits.first) return EvaluationResult.deficit;
    if (gainedWeight >= limits.last + 0.1) return EvaluationResult.excess;
    return EvaluationResult.normal;
  }

  static double bmi(double weightKg, double heightCm) {
    final heightM = heightCm / 100;
    if (heightM <= 0) throw ArgumentError('La talla debe ser mayor que cero');
    return weightKg / pow(heightM, 2);
  }
}
