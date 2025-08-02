import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/data/services/question_data_source.dart';

final dataSourceProvidersProvider = Provider((ref) {
  return QuestionDataSource();
});
