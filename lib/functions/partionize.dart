import 'dart:math' show Random, max;

List<int> partitionize(int total, int count) {
  final rand = Random();
  final average = total / count;
  final raw = List.generate(count, (_) {
    // Random value around average, capped to positive range
    final variation = rand.nextDouble() * average;
    return max(
      0,
      (average - variation + rand.nextDouble() * variation * 2).round(),
    );
  });

  // Normalize to make sure it sums to 'total'
  final sum = raw.fold(0, (a, b) => a + b);
  final scaled = raw.map((x) => (x * total / sum).round()).toList();

  // Fix any rounding errors
  int diff = total - scaled.reduce((a, b) => a + b);
  while (diff != 0) {
    final i = rand.nextInt(count);
    scaled[i] += diff > 0 ? 1 : -1;
    diff = total - scaled.reduce((a, b) => a + b);
  }

  return scaled;
}
