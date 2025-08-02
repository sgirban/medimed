import 'package:hive/hive.dart';
import 'package:medimed/data/models/question.dart';

class QuestionAdapter extends TypeAdapter<Question> {
  @override
  final int typeId = 0;

  @override
  Question read(BinaryReader reader) {
    return Question(
      id: reader.readString(),
      subject: reader.readString(),
      questionText: reader.readString(),
      answers: reader.readList().cast<String>(),
      correctAnswers: reader.readList().cast<int>(),
    );
  }

  @override
  void write(BinaryWriter writer, Question obj) {
    writer
      ..writeString(obj.id)
      ..writeString(obj.subject)
      ..writeString(obj.questionText)
      ..writeList(obj.answers)
      ..writeList(obj.correctAnswers);
  }
}
