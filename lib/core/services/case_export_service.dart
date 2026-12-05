import 'package:csv/csv.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'database/evaluation_repository.dart';

class CaseExportService {
  Future<void> exportDeficitCases() async {
    final records = await EvaluationRepository().getDeficitCases();
    final rows = <List<dynamic>>[
      [
        'Fecha', 'Tipo de evaluación', 'Nombre', 'Apellido', 'Cédula',
        'Comunidad', 'Sexo', 'Edad', 'Peso kg', 'Talla cm', 'IMC',
        'Semana embarazo', 'Peso pregestacional', 'Ganancia peso', 'Resultado'
      ],
      ...records.map((r) => [
            r.date,
            r.evaluationType.name,
            r.firstName ?? '',
            r.lastName ?? '',
            r.documentId ?? '',
            r.community ?? '',
            r.sex?.name ?? '',
            r.age,
            r.weight ?? '',
            r.height ?? '',
            r.bmi ?? '',
            r.gestationalWeek ?? '',
            r.pregestationalWeight ?? '',
            r.gainedWeight ?? '',
            r.result.code,
          ]),
    ];

    final csv = const ListToCsvConverter(fieldDelimiter: ';').convert(rows);
    final directory = await getTemporaryDirectory();
    final file = await _writeFile(directory.path, 'casos_B_mipeso_salud.csv', csv);
    await Share.shareXFiles([XFile(file.path)], text: 'Casos B - MiPeso Salud');
  }

  Future<dynamic> _writeFile(String path, String name, String content) async {
    final file = await (() async {
      final io = await import('dart:io');
      return io.File('$path/$name').writeAsString(content, flush: true);
    })();
    return file;
  }
}
