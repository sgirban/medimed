import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'chapter.freezed.dart';
part 'chapter.g.dart';

@freezed
@HiveType(typeId: 1)
abstract class Chapter with _$Chapter {
  const factory Chapter({
    @HiveField(0) required String id,
    @HiveField(1) required String title,
    @HiveField(2) required String subject,
    @HiveField(3) @Default(0) int questionCount,
    @HiveField(4) required int chapterNumber,
  }) = _Chapter;
  factory Chapter.fromJson(Map<String, dynamic> json) =>
      _$ChapterFromJson(json);
}
