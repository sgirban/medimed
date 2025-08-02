import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/theme/colours.dart';

class PracticeScreen extends ConsumerWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      color: surfaceColor,
      child: Center(
        child: Text('Practice Screen', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
