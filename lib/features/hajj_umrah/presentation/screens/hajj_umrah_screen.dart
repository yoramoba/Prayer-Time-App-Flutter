import 'package:flutter/material.dart';

import '../../../../core/widgets/app_page.dart';
import '../../domain/entities/ritual_step.dart';

class HajjUmrahScreen extends StatelessWidget {
  const HajjUmrahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Hajj & Umrah',
      subtitle: 'Step-by-step rituals and common guidance.',
      icon: Icons.mosque_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _GuideSection(title: 'Umrah guide', steps: _umrahSteps),
          const SizedBox(height: 16),
          _GuideSection(title: 'Hajj guide', steps: _hajjSteps),
        ],
      ),
    );
  }
}

class _GuideSection extends StatelessWidget {
  const _GuideSection({required this.title, required this.steps});

  final String title;
  final List<RitualStep> steps;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            ...steps.indexed.map(
              (entry) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(child: Text('${entry.$1 + 1}')),
                title: Text(entry.$2.title),
                subtitle: Text(entry.$2.description),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const _umrahSteps = [
  RitualStep(
    title: 'Ihram',
    description: 'Make intention, enter Ihram, and recite the Talbiyah.',
  ),
  RitualStep(
    title: 'Tawaf',
    description: 'Perform seven circuits around the Kaaba.',
  ),
  RitualStep(
    title: "Sa'i",
    description: 'Walk seven times between Safa and Marwah.',
  ),
  RitualStep(
    title: 'Halq or Taqsir',
    description: 'Shave or trim the hair to complete Umrah.',
  ),
];

const _hajjSteps = [
  RitualStep(
    title: 'Ihram and Mina',
    description: 'Enter Ihram and spend the day in Mina.',
  ),
  RitualStep(
    title: 'Arafah',
    description: 'Stand in prayer and dua on the day of Arafah.',
  ),
  RitualStep(
    title: 'Muzdalifah',
    description: 'Spend the night and collect pebbles.',
  ),
  RitualStep(
    title: 'Jamarat and sacrifice',
    description: 'Stone the Jamarat and complete sacrifice where applicable.',
  ),
  RitualStep(
    title: 'Tawaf Al-Ifadah',
    description: 'Return to Makkah for Tawaf and Sa’i.',
  ),
];
