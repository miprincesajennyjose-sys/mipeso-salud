import 'package:sqflite/sqflite.dart';

import '../models/evaluation_models.dart';
import '../database/database_helper.dart';

class EvaluationRepository {
  Future<int> insert(EvaluationRecord record) async {
    final db = await DatabaseHelper.instance.database;
    return db.insert('evaluations', record.toMap());
  }

  Future<List<EvaluationRecord>> getAll() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('evaluations', orderBy: 'date DESC, id DESC');
    return rows.map(EvaluationRecord.fromMap).toList();
  }

  Future<List<EvaluationRecord>> getDeficitCases() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query(
      'evaluations',
      where: 'result_code = ?',
      whereArgs: ['B'],
      orderBy: 'date DESC',
    );
    return rows.map(EvaluationRecord.fromMap).toList();
  }

  Future<Map<String, int>> statistics() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.rawQuery(
      'SELECT result_code, COUNT(*) AS total FROM evaluations GROUP BY result_code',
    );
    return {
      for (final row in rows) '${row['result_code']}': (row['total'] as int)
    };
  }
}

class EvaluationRecord {
  final String date;
  final EvaluationType evaluationType;
  final Sex? sex;
  final String age;
  final double? weight;
  final double? height;
  final double? bmi;
  final int? gestationalWeek;
  final double? pregestationalWeight;
  final double? gainedWeight;
  final EvaluationResult result;
  final String? firstName;
  final String? lastName;
  final String? documentId;
  final String? community;

  const EvaluationRecord({
    required this.date,
    required this.evaluationType,
    required this.result,
    this.sex,
    this.age = '',
    this.weight,
    this.height,
    this.bmi,
    this.gestationalWeek,
    this.pregestationalWeight,
    this.gainedWeight,
    this.firstName,
    this.lastName,
    this.documentId,
    this.community,
  });

  Map<String, Object?> toMap() => {
        'date': date,
        'evaluation_type': evaluationType.name,
        'sex': sex?.name,
        'age': age,
        'weight': weight,
        'height': height,
        'bmi': bmi,
        'gestational_week': gestationalWeek,
        'pregestational_weight': pregestationalWeight,
        'gained_weight': gainedWeight,
        'result_code': result.code,
        'first_name': firstName,
        'last_name': lastName,
        'document_id': documentId,
        'community': community,
      };

  factory EvaluationRecord.fromMap(Map<String, Object?> map) => EvaluationRecord(
        date: map['date'] as String,
        evaluationType: EvaluationType.values.byName(map['evaluation_type'] as String),
        sex: map['sex'] == null ? null : Sex.values.byName(map['sex'] as String),
        age: map['age'] as String? ?? '',
        weight: map['weight'] as double?,
        height: map['height'] as double?,
        bmi: map['bmi'] as double?,
        gestationalWeek: map['gestational_week'] as int?,
        pregestationalWeight: map['pregestational_weight'] as double?,
        gainedWeight: map['gained_weight'] as double?,
        result: (map['result_code'] == 'B')
            ? EvaluationResult.deficit
            : (map['result_code'] == 'A++')
                ? EvaluationResult.excess
                : EvaluationResult.normal,
        firstName: map['first_name'] as String?,
        lastName: map['last_name'] as String?,
        documentId: map['document_id'] as String?,
        community: map['community'] as String?,
      );
}
