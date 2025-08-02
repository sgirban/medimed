import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/presentation/providers/data_source_providers.dart';

class ExamScreen extends ConsumerWidget {
  const ExamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataSource = ref.read(dataSourceProvidersProvider);
    final bioChapters = dataSource.getChaptersBySubject('Biology');
    return FutureBuilder(
      future: bioChapters,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No chapters available'));
        }

        final chapters = snapshot.data!;
        return ListView.builder(
          itemCount: chapters.length,
          itemBuilder: (context, index) {
            final chapter = chapters[index];
            return ListTile(
              title: Text(chapter.title),
              subtitle: Text(chapter.subject),
              onTap: () {
                // Navigate to chapter details or questions
              },
            );
          },
        );
      },
    );
  }
}
