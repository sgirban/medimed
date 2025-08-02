import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/data/models/chapter.dart';

class ChapterListTile extends ConsumerWidget {
  const ChapterListTile({super.key, required this.chapter});
  final Chapter chapter;

  Image? _getChapterImage() {
    if (chapter.subject == 'Chemistry') {
      return null;
    }
    try {
      final image = Image.asset(
        'assets/chapters/${chapter.id}_bg.png',
        fit: BoxFit.cover,
      );
      return image;
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: 200,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        color: Color(0xFFDDEBFE),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: SizedBox(
              width: double.maxFinite,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child:
                    _getChapterImage() ??
                    const Icon(Icons.book, size: 50, color: Colors.grey),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    chapter.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Text(
                  '${chapter.questionCount} întrebări',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
