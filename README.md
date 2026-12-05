# MiPeso Salud

Aplicación móvil Android **offline** para tamizaje nutricional comunitario.

## Objetivo

Permite registrar datos antropométricos y clasificar los resultados como:

- **A**: adecuado/normal
- **A++**: exceso
- **B**: déficit/bajo peso

Los casos B requieren nombres, apellidos, cédula y comunidad.

## Poblaciones soportadas

- 0–24 meses: sexo, edad en meses y peso.
- 2–10 años: sexo, talla y peso.
- Más de 10 años: sexo, edad, peso y talla para cálculo de IMC.
- Embarazadas: semana de gestación, peso pregestacional y peso actual.

## Funcionalidades previstas

- Funcionamiento sin internet.
- Base de datos local.
- Historial de evaluaciones.
- Captura obligatoria de datos personales para casos B.
- Exportación de casos B a Excel/CSV.
- Panel de estadísticas y filtros.
- Interfaz diseñada para trabajo comunitario en exteriores.

## Tecnologías

- Flutter
- Dart
- SQLite para almacenamiento local
- Excel/CSV para exportación

> Herramienta de tamizaje comunitario. Las tablas deben ser validadas por personal sanitario y los resultados no sustituyen un diagnóstico clínico.
