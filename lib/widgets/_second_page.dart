import 'package:flutter/material.dart';
import '../models/_exam.dart';
import 'package:intl/intl.dart';

class InfoPage extends StatelessWidget {
  final Exam exam;

  const InfoPage({Key? key, required this.exam}) : super(key: key);

  String formatDate(DateTime dateTime) {
    final formatter = DateFormat('dd.MM.yyyy HH:mm');
    return formatter.format(dateTime);
  }

  String timeUntilExam() {
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    if (diff.isNegative) {
      return "Испитот веќе помина";
    } else {
      return "$days дена, $hours часа";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Детален преглед на испит')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("Датум и време: ${formatDate(exam.dateTime)}"),
            Text("Простории: ${exam.rooms.join(', ')}"),
            const SizedBox(height: 20),
            Text(
              "Преостанато време: ${timeUntilExam()}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Назад'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
