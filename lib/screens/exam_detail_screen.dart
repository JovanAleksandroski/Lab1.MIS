import 'package:flutter/material.dart';
import '../models/exam.dart';
import 'package:intl/intl.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    Duration diff = exam.dateTime.difference(DateTime.now());
    String remaining = diff.isNegative
        ? 'Испитот е завршен'
        : '${diff.inDays} дена, ${diff.inHours % 24} часа';

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subject),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Предмет: ${exam.subject}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.calendar_today),
                const SizedBox(width: 8),
                Text('Датум: ${DateFormat('dd.MM.yyyy').format(exam.dateTime)}'),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(Icons.access_time),
                const SizedBox(width: 8),
                Text('Време: ${DateFormat('HH:mm').format(exam.dateTime)}'),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(Icons.room),
                const SizedBox(width: 8),
                Text('Простории: ${exam.rooms.join(', ')}'),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(Icons.timer),
                const SizedBox(width: 8),
                Text('Преостанато време: $remaining', style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
