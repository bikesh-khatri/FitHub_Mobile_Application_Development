class StatModel {
  final String label;
  final String value;
  final String? unit;
  final String? note;
  final double? progress;

  const StatModel({
    required this.label,
    required this.value,
    this.unit,
    this.note,
    this.progress,
  });
}
