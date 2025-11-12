import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import './models/_exam.dart';
import './widgets/_second_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Распоред за испити - 221255'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Exam> exams = [];

  @override
  void initState() {
    super.initState();
    exams.addAll([
      Exam(
        name: "Структурно Програмирање",
        dateTime: DateTime(2025, 11, 15, 8, 0),
        rooms: ["221", "115"],
      ),
      Exam(
        name: "Напредно Програмирање",
        dateTime: DateTime(2025, 11, 15, 16, 30),
        rooms: ["115", "225"],
      ),
      Exam(
        name: "Вовед во наука за податоци",
        dateTime: DateTime(2025, 11, 17, 8, 0),
        rooms: ["225", "117"],
      ),
      Exam(
        name: "Дигитизација",
        dateTime: DateTime(2025, 11, 17, 16, 0),
        rooms: ["117", "3"],
      ),
      Exam(
        name: "Интерактивни апликации",
        dateTime: DateTime(2025, 11, 18, 9, 0),
        rooms: ["3", "13"],
      ),
      Exam(
        name: "Програмирање на видео игри",
        dateTime: DateTime(2025, 11, 18, 13, 0),
        rooms: ["13", "2"],
      ),
      Exam(
        name: "Бази на податоци",
        dateTime: DateTime(2025, 11, 19, 8, 0),
        rooms: ["2", "221"],
      ),
      Exam(
        name: "Бизнис и менаџмент",
        dateTime: DateTime(2025, 11, 19, 18, 30),
        rooms: ["221", "115"],
      ),
      Exam(
        name: "Напреден веб дизајн",
        dateTime: DateTime(2025, 11, 20, 12, 30),
        rooms: ["115", "225"],
      ),
      Exam(
        name: "Математика 3",
        dateTime: DateTime(2025, 11, 20, 17, 0),
        rooms: ["225", "117"],
      ),
    ]);

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  String formatDate(DateTime dateTime) {
    final formatter = DateFormat('dd.MM.yyyy HH:mm');
    return formatter.format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: exams.length,
              itemBuilder: (context, index) {
                final exam = exams[index];
                final isPast = exam.dateTime.isBefore(DateTime.now());
                final cardColor = isPast ? Colors.grey[300] : Colors.green[100];

                return Card(
                  color: cardColor,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: Icon(
                      isPast ? Icons.history : Icons.schedule,
                      color: isPast ? Colors.grey[700] : Colors.green[700],
                    ),
                    title: Text(
                      exam.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Датум: ${formatDate(exam.dateTime)}\nПростории: ${exam.rooms.join(', ')}",
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => InfoPage(exam: exam),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              "Вкупно испити: ${exams.length}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
