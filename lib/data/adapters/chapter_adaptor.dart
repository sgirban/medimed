import 'package:hive/hive.dart';
import 'package:medimed/data/models/chapter.dart';

class ChapterAdapter extends TypeAdapter<Chapter> {
  @override
  final int typeId = 1;

  @override
  Chapter read(BinaryReader reader) {
    return Chapter(
      id: reader.readString(),
      title: reader.readString(),
      subject: reader.readString(),
      questionCount: reader.readInt(),
      chapterNumber: reader.readInt(),
    );
  }

  @override
  void write(BinaryWriter writer, Chapter obj) {
    writer
      ..writeString(obj.id)
      ..writeString(obj.title)
      ..writeString(obj.subject)
      ..writeInt(obj.questionCount)
      ..writeInt(obj.chapterNumber);
  }
}
