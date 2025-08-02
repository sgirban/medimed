import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/presentation/providers/data_source_providers.dart';
import 'package:medimed/presentation/providers/practice_providers.dart';
import 'package:medimed/presentation/widgets/chapter_list_tile.dart';
import 'package:medimed/presentation/widgets/subejct_selector_widget.dart';

class PracticeScreen extends ConsumerWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataSource = ref.watch(dataSourceProvidersProvider);
    return Column(
      children: [
        SubjectSelectorWidget(),
        FutureBuilder(
          future: dataSource.getChaptersBySubject(
            ref.watch(practiceSelectedSubjectProvider),
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('Nu au fost găsite capitole.'));
            }

            final chapters = snapshot.data!;
            chapters.sort((a, b) => a.chapterNumber.compareTo(b.chapterNumber));
            return Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: chapters.length,
                itemBuilder: (context, index) {
                  final chapter = chapters[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ChapterListTile(chapter: chapter),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}
