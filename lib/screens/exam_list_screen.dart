import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import '../widgets/gradient_app_bar.dart';
import 'exam_details_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  static final List<Exam> exams = [
    Exam(
      subjectName: 'Структурно програмирање',
      dateTime: DateTime(2026, 11, 10, 9, 0),
      rooms: ['Лабораторија 1'],
    ),
    Exam(
      subjectName: 'Дискретна математика',
      dateTime: DateTime(2026, 11, 15, 10, 0),
      rooms: ['А1', 'А2'],
    ),
    Exam(
      subjectName: 'Објектно-ориентирано програмирање',
      dateTime: DateTime(2026, 11, 20, 12, 0),
      rooms: ['Лабораторија 2'],
    ),
    Exam(
      subjectName: 'Калкулус',
      dateTime: DateTime(2026, 11, 25, 9, 30),
      rooms: ['Б1'],
    ),
    Exam(
      subjectName: 'Компјутерски мрежи',
      dateTime: DateTime(2026, 12, 1, 11, 0),
      rooms: ['А1', 'А3'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2026, 12, 12, 9, 0),
      rooms: ['Лабораторија 1'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2026, 12, 18, 10, 0),
      rooms: ['Б2', 'Б3'],
    ),
    Exam(
      subjectName: 'Софтверско инженерство',
      dateTime: DateTime(2027, 1, 10, 12, 0),
      rooms: ['А2'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2027, 1, 15, 9, 0),
      rooms: ['Лабораторија 2'],
    ),
    Exam(
      subjectName: 'Вештачка интелигенција',
      dateTime: DateTime(2027, 1, 20, 11, 0),
      rooms: ['А1', 'А2'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort(
        (a, b) => a.dateTime.compareTo(b.dateTime),
      );

    return Scaffold(
      appBar: const GradientAppBar(
        title: 'Распоред за испити - 231123',
        icon: Icons.event_note,
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 12),
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];

                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExamDetailsScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          ExamCountBadge(
            count: sortedExams.length,
          ),
        ],
      ),
    );
  }
}