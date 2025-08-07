import 'package:flutter/foundation.dart';
import 'package:medimed/functions/partionize.dart';

void main() {
  final partitions = partitionize(100, 5);
  debugPrint(partitions.toString());
}
