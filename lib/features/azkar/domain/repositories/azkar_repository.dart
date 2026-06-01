import '../entities/azkar_item.dart';

abstract class AzkarRepository {
  List<String> getCategories();
  List<AzkarItem> getAzkarByCategory(String category);
}
