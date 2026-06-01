class AzkarItem {
  const AzkarItem({
    required this.id,
    required this.category,
    required this.arabic,
    required this.translation,
    required this.repetitions,
  });

  final int id;
  final String category;
  final String arabic;
  final String translation;
  final int repetitions;
}
