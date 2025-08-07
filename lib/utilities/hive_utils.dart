import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:medimed/data/adapters/chapter_adaptor.dart';
import 'package:medimed/data/adapters/question_adapter.dart';
import 'package:medimed/data/models/chapter.dart';
import 'package:medimed/data/models/question.dart';

Future<void> initializeHive() async {
  await Hive.initFlutter();
  // Register adapters
  Hive.registerAdapter(QuestionAdapter());
  Hive.registerAdapter(ChapterAdapter());

  // Open boxes
  final qbox = await Hive.openLazyBox<Question>('questions');
  await Hive.openBox<Chapter>('chapters');
  if (Hive.box<Chapter>('chapters').isEmpty) {
    // If the chapters box is empty, add some initial chapters
    int cnum = 1;
    await Hive.box<Chapter>('chapters').put(
      'CFC',
      Chapter(
        id: 'CFC',
        title: 'Celulele și fiziologia celulară',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'ST',
      Chapter(
        id: 'ST',
        title: 'Sistemul tegumentar',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'TN',
      Chapter(
        id: 'TN',
        title: 'Țesutul nervos. Organizarea sistemului nervos',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'OS',
      Chapter(
        id: 'OS',
        title: 'Organe de simț',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'TO',
      Chapter(
        id: 'TO',
        title: 'Țesutul osos',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'SM',
      Chapter(
        id: 'SM',
        title: 'Sistemul muscular',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'SD',
      Chapter(
        id: 'SD',
        title: 'Sistemul digestiv',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'SSI',
      Chapter(
        id: 'SSI',
        title: 'Sângele și sistemul imun',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'SCL',
      Chapter(
        id: 'SCL',
        title: 'Sistemul cardiovascular. Sistemul limfatic',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'SR',
      Chapter(
        id: 'SR',
        title: 'Sistemul respirator',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'SU',
      Chapter(
        id: 'SU',
        title: 'Sistemul urinar',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'GE',
      Chapter(
        id: 'GE',
        title: 'Glandele endocrine',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'MN',
      Chapter(
        id: 'MN',
        title: 'Metabolism și nutriție',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'SRE',
      Chapter(
        id: 'SRE',
        title: 'Sistemul reproducător',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IR',
      Chapter(
        id: 'IR',
        title: 'Întrebări recapitulative',
        subject: 'Biology',
        chapterNumber: cnum++,
      ),
    );
    cnum = 1;
    // Chimie
    await Hive.box<Chapter>('chapters').put(
      'IH',
      Chapter(
        id: 'IH',
        title: 'Hidrocarburi (I)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IAF',
      Chapter(
        id: 'IAF',
        title: 'Alcooli și fenoli (I)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IAC',
      Chapter(
        id: 'IAC',
        title: 'Aldehide și cetone (I)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IACEL',
      Chapter(
        id: 'IACEL',
        title: 'Acizi carboxilici și esteri. Lipide (I)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'ICOA',
      Chapter(
        id: 'ICOA',
        title: 'Compuși organici cu azot (I)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'ICAB',
      Chapter(
        id: 'ICAB',
        title: 'Caracter acido-bazic (I)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IP',
      Chapter(
        id: 'IP',
        title: 'Proteine (I)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IG',
      Chapter(
        id: 'IG',
        title: 'Glucide (I)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IIH',
      Chapter(
        id: 'IIH',
        title: 'Hidrocarburi (II)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IIAF',
      Chapter(
        id: 'IIAF',
        title: 'Alcooli și fenoli (II)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IIAC',
      Chapter(
        id: 'IIAC',
        title: 'Aldehide și cetone (II)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IIACEL',
      Chapter(
        id: 'IIACEL',
        title: 'Acizi carboxilici și esteri. Lipide (II)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IICOA',
      Chapter(
        id: 'IICOA',
        title: 'Compuși organici cu azot (II)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IICAB',
      Chapter(
        id: 'IICAB',
        title: 'Caracter acido-bazic (II)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IIP',
      Chapter(
        id: 'IIP',
        title: 'Proteine (II)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IIG',
      Chapter(
        id: 'IIG',
        title: 'Glucide (II)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IIISC',
      Chapter(
        id: 'IIISC',
        title: 'Structură chimică. Formulă moleculară. Izomerie (III)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'IIISC',
      Chapter(
        id: 'IIISC',
        title: 'Soluții (III)',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
    await Hive.box<Chapter>('chapters').put(
      'AM',
      Chapter(
        id: 'AM',
        title: 'Aplicații medicale',
        subject: 'Chemistry',
        chapterNumber: cnum++,
      ),
    );
  }

  if (kDebugMode) {
    await qbox.clear();
    await qbox.put(
      'SU-1',
      Question(
        id: 'SU-1',
        subject: 'Biology',
        questionText:
            'Selectati afirmatiile adevărate referitoare la functiile sistemului urinar:',
        answers: [
          'Principala functie a sistemului urinar este formarea urinei din serul sanguin (un fluidcomplet lipsit de proteine)',
          'Functia primară a sistemului urinar este realizată de rinichi împreună cu alte organe asociate (structuri anexe)',
          'Functia primară a sistemului urinar constă în reglarea compoziției şi a concentratie fluidelor extracelulare (plasma și fluidele tisulare)',
          'Rinichii contribuie la mentinerea presiunii sângelui prin reglarea volumului plasmei sanguine',
          'Rinichii si structurile anexe asigură reglarea echilibrului acido-bazic în mediul intracelular, prin reglarea presiunii sângelui',
        ],
        correctAnswers: [2, 3, 4],
      ),
    );
    await qbox.put(
      'SU-3',
      Question(
        id: 'SU-3',
        subject: 'Biology',
        questionText:
            'Constituie componente ale sistemului urinar următoarele:',
        answers: [
          'Rinichii, organe pereche, localizati în cavitatea abdominală, retroperitoneal',
          'Vezica urinară, situată în cavitatea abdominală, posterior de simfiza pubiană',
          'Structurile anexe (ureterul, uretrele)',
          'Structurile anexe (ureterele, vezica urinară)',
          'Ureterul (organ pereche. tubular, care asigură transportul urinei de la rinichi la vezica urinară)',
        ],
        correctAnswers: [1, 4, 5],
      ),
    );
  }
}
