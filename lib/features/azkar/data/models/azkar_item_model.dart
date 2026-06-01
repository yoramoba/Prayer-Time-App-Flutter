import '../../domain/entities/azkar_item.dart';

class AzkarItemModel extends AzkarItem {
  const AzkarItemModel({
    required super.id,
    required super.category,
    required super.arabic,
    required super.translation,
    required super.repetitions,
  });
}
