import '../repositories/azkar_repository.dart';

class GetAzkarCategories {
  const GetAzkarCategories(this._repository);

  final AzkarRepository _repository;

  List<String> call() => _repository.getCategories();
}
