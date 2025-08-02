import 'package:flutter_riverpod/flutter_riverpod.dart';

final practiceSelectedSubjectProvider = StateProvider<String>((ref) {
  return 'Biology'; // Default subject
});
