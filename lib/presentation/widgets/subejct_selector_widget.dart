import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/presentation/providers/practice_providers.dart';
import 'package:medimed/theme/colours.dart';

class SubjectSelectorWidget extends ConsumerStatefulWidget {
  const SubjectSelectorWidget({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _State();
}

class _State extends ConsumerState<SubjectSelectorWidget> {
  String selectedSubject = 'Biology';
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (ref.read(practiceSelectedSubjectProvider) != 'Biology') {
                  ref.read(practiceSelectedSubjectProvider.notifier).state =
                      'Biology';
                }
                setState(() {
                  selectedSubject = 'Biology';
                });
              },
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  boxShadow: selectedSubject == 'Biology'
                      ? [
                          BoxShadow(
                            color: darkOutline.withValues(alpha: 0.5),
                            blurRadius: 5,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xff0081A7), Color(0xff00afb9)],
                  ),
                  border: selectedSubject == 'Biology'
                      ? Border.all(color: darkerOutline, width: 3)
                      : null,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Biologie',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Image(
                      image: AssetImage('assets/chapters/bio.png'),
                      width: 50,
                      height: 50,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (ref.read(practiceSelectedSubjectProvider) != 'Chemistry') {
                  ref.read(practiceSelectedSubjectProvider.notifier).state =
                      'Chemistry';
                }
                setState(() {
                  selectedSubject = 'Chemistry';
                });
              },
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xfff07167), Color(0xfffed9b7)],
                  ),
                  boxShadow: selectedSubject == 'Chemistry'
                      ? [
                          BoxShadow(
                            color: darkOutline.withValues(alpha: 0.5),
                            blurRadius: 5,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                  border: selectedSubject == 'Chemistry'
                      ? Border.all(color: darkerOutline, width: 3)
                      : null,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Chimie',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Image(
                      image: AssetImage('assets/chapters/chm.png'),
                      width: 50,
                      height: 50,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
