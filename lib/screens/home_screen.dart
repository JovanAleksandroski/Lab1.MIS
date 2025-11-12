import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  List<Exam> get exams {
    return [
      Exam(subject: 'Математика 1', dateTime: DateTime(2025, 11, 15, 9, 0), rooms: ['Лаб бр.215']),
      Exam(subject: 'Математика 2', dateTime: DateTime(2025, 11, 17, 11, 0), rooms: ['Лаб бр.117']),
      Exam(subject: 'Математика 3', dateTime: DateTime(2025, 11, 20, 14, 0), rooms: ['Лаб бр.138']),
      Exam(subject: 'Структурно Програмирање', dateTime: DateTime(2025, 11, 22, 10, 0), rooms: ['Лаб бр.2']),
      Exam(subject: 'Објектно Порогрмирање', dateTime: DateTime(2025, 11, 25, 12, 0), rooms: ['Лаб бр.3']),
      Exam(subject: 'Основи на Веб Дизајн', dateTime: DateTime(2025, 11, 27, 13, 0), rooms: ['Лаб бр.13']),
      Exam(subject: 'Професјонални вештини', dateTime: DateTime(2025, 11, 28, 9, 0), rooms: ['Лаб бр.12']),
      Exam(subject: 'Бизнис и менаџмент', dateTime: DateTime(2025, 11, 29, 10, 0), rooms: ['АМФ ФИНКИ']),
      Exam(subject: 'Маркетинг', dateTime: DateTime(2025, 12, 1, 11, 0), rooms: ['АМФ ТМФ']),
      Exam(subject: 'Оперативни системи', dateTime: DateTime(2025, 12, 3, 12, 0), rooms: ['АМФ МФ']),
    ]..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 211248'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: exams.length,
              itemBuilder: (ctx, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ExamDetailScreen(exam: exams[index]),
                      ),
                    );
                  },
                  child: ExamCard(exam: exams[index]),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Chip(
              label: Text('Вкупно испити: ${exams.length}'),
              backgroundColor: Colors.blueAccent,
              labelStyle: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
