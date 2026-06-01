import 'package:flutter/material.dart';

import '../../../../core/widgets/app_page.dart';
import '../../data/repositories/azkar_repository_impl.dart';
import '../../domain/usecases/get_azkar_by_category.dart';
import '../../domain/usecases/get_azkar_categories.dart';
import '../widgets/azkar_card.dart';

class AzkarScreen extends StatefulWidget {
  const AzkarScreen({super.key});

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  late final GetAzkarCategories _getCategories;
  late final GetAzkarByCategory _getAzkarByCategory;
  String _category = 'Morning';
  final Map<String, Set<int>> _completed = {};

  @override
  void initState() {
    super.initState();
    const repository = AzkarRepositoryImpl();
    _getCategories = GetAzkarCategories(repository);
    _getAzkarByCategory = GetAzkarByCategory(repository);
  }

  @override
  Widget build(BuildContext context) {
    final categories = _getCategories();
    final items = _getAzkarByCategory(_category);

    return AppPage(
      title: 'Azkar & Dua',
      subtitle: 'Morning, evening, sleep, travel, and protection remembrances.',
      icon: Icons.auto_awesome,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories
                  .map(
                    (category) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        selected: _category == category,
                        label: Text(category),
                        onSelected: (_) => setState(() => _category = category),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),
          ...items.map((item) {
            final done = _completed[item.category]?.contains(item.id) ?? false;
            return AzkarCard(
              item: item,
              isCompleted: done,
              onCompletedPressed: () {
                setState(() {
                  final categorySet = _completed.putIfAbsent(
                    item.category,
                    () => <int>{},
                  );
                  if (!categorySet.add(item.id)) {
                    categorySet.remove(item.id);
                  }
                });
              },
            );
          }),
        ],
      ),
    );
  }
}
