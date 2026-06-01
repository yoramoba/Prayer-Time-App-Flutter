import '../entities/azkar_item.dart';
import '../repositories/azkar_repository.dart';

class GetAzkarByCategory {
  const GetAzkarByCategory(this._repository);

  final AzkarRepository _repository;

  List<AzkarItem> call(String category) {
    return _repository.getAzkarByCategory(category);
  }
}
