import '../models/azkar_item_model.dart';

class AzkarLocalDataSource {
  const AzkarLocalDataSource();

  List<String> getCategories() => const [
    'Morning',
    'Evening',
    'Sleep',
    'Travel',
    'Protection',
  ];

  List<AzkarItemModel> getItems() => const [
    AzkarItemModel(
      id: 1,
      category: 'Morning',
      arabic: 'Asbahna wa asbahal mulku lillah',
      translation:
          'We have entered the morning and all dominion belongs to Allah.',
      repetitions: 1,
    ),
    AzkarItemModel(
      id: 2,
      category: 'Morning',
      arabic: 'SubhanAllahi wa bihamdihi',
      translation: 'Glory is to Allah and praise is to Him.',
      repetitions: 100,
    ),
    AzkarItemModel(
      id: 3,
      category: 'Evening',
      arabic: 'Amsayna wa amsal mulku lillah',
      translation:
          'We have entered the evening and all dominion belongs to Allah.',
      repetitions: 1,
    ),
    AzkarItemModel(
      id: 4,
      category: 'Sleep',
      arabic: 'Bismika Allahumma amutu wa ahya',
      translation: 'In Your name, O Allah, I die and I live.',
      repetitions: 1,
    ),
    AzkarItemModel(
      id: 5,
      category: 'Travel',
      arabic: 'Subhana alladhi sakhkhara lana hadha',
      translation: 'Glory is to the One who has subjected this to us.',
      repetitions: 1,
    ),
    AzkarItemModel(
      id: 6,
      category: 'Protection',
      arabic: 'Bismillahi alladhi la yadurru ma asmihi shay',
      translation: 'In the name of Allah, with whose name nothing can harm.',
      repetitions: 3,
    ),
  ];
}
