import '../../domain/entities/azkar_item.dart';
import '../../domain/repositories/azkar_repository.dart';
import '../datasources/azkar_local_datasource.dart';

class AzkarRepositoryImpl implements AzkarRepository {
  const AzkarRepositoryImpl({AzkarLocalDataSource? localDataSource})
    : _localDataSource = localDataSource ?? const AzkarLocalDataSource();

  final AzkarLocalDataSource _localDataSource;

  @override
  List<String> getCategories() => _localDataSource.getCategories();

  @override
  List<AzkarItem> getAzkarByCategory(String category) {
    return _localDataSource
        .getItems()
        .where((item) => item.category == category)
        .toList();
  }
}
