import 'package:flutter/material.dart';

import '../../domain/entities/ayah.dart';
import 'bookmark_button.dart';

class AyahView extends StatelessWidget {
  const AyahView({
    super.key,
    required this.ayah,
    required this.fontSize,
    required this.isBookmarked,
    required this.onBookmarkPressed,
  });

  final Ayah ayah;
  final double fontSize;
  final bool isBookmarked;
  final VoidCallback onBookmarkPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  child: Text(ayah.numberInSurah.toString()),
                ),
                const Spacer(),
                BookmarkButton(
                  isBookmarked: isBookmarked,
                  onPressed: onBookmarkPressed,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              ayah.text,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: fontSize,
                height: 1.9,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
