import 'package:flutter/material.dart';

import '../../domain/entities/azkar_item.dart';

class AzkarCard extends StatelessWidget {
  const AzkarCard({
    super.key,
    required this.item,
    required this.isCompleted,
    required this.onCompletedPressed,
  });

  final AzkarItem item;
  final bool isCompleted;
  final VoidCallback onCompletedPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              item.arabic,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                fontSize: 24,
                height: 1.8,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(item.translation),
            const SizedBox(height: 12),
            Row(
              children: [
                Chip(
                  avatar: const Icon(Icons.repeat, size: 18),
                  label: Text('${item.repetitions}x'),
                ),
                const Spacer(),
                FilledButton.tonalIcon(
                  onPressed: onCompletedPressed,
                  icon: Icon(
                    isCompleted
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                  ),
                  label: Text(isCompleted ? 'Completed' : 'Mark done'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
