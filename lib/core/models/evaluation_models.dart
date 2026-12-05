enum Sex { masculino, femenino }

enum EvaluationType { ageWeight, weightHeight, bmi, pregnancy }

enum ResultCategory { normal, excess, deficit }

class EvaluationResult {
  final ResultCategory category;
  final String code;
  final String label;
  final String range;

  const EvaluationResult({
    required this.category,
    required this.code,
    required this.label,
    required this.range,
  });

  static const normal = EvaluationResult(
    category: ResultCategory.normal,
    code: 'A',
    label: 'Adecuado',
    range: 'Dentro del rango normal',
  );

  static const excess = EvaluationResult(
    category: ResultCategory.excess,
    code: 'A++',
    label: 'Exceso',
    range: 'Por encima del rango normal',
  );

  static const deficit = EvaluationResult(
    category: ResultCategory.deficit,
    code: 'B',
    label: 'Déficit',
    range: 'Por debajo del rango normal',
  );
}
