// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:university_schedule/main.dart';

class Exam {
  String name;
  DateTime dateTime;
  List<String> rooms;

  Exam(this.name, this.dateTime, this.rooms);
}

void main() {
  List<String> rooms = ["221", "115", "225", "117", "3", "13", "2"];

  var structuralProgramming = Exam(
    "Structural Programming",
    DateTime(2025, 11, 15, 8, 0, 0, 0, 0),
    rooms,
  );
  var advancedProgramming = Exam(
    "Advanced Programming",
    DateTime(2025, 11, 15, 16, 30, 0, 0, 0),
    rooms,
  );
  var introductionToComputing = Exam(
    "Introduction to Computing",
    DateTime(2025, 11, 17, 8, 0, 0, 0, 0),
    rooms,
  );
  var digitization = Exam(
    "Digitization",
    DateTime(2025, 11, 17, 16, 0, 0, 0, 0),
    rooms,
  );
  var interactiveApps = Exam(
    "Interactive Applications",
    DateTime(2025, 11, 18, 9, 0, 0, 0, 0),
    rooms,
  );
  var videGamePRogramming = Exam(
    "Videogame Programming",
    DateTime(2025, 11, 18, 13, 0, 0, 0, 0),
    rooms,
  );
  var databases = Exam(
    "Databases",
    DateTime(2025, 11, 19, 8, 0, 0, 0, 0),
    rooms,
  );
  var businessAndMAnagement = Exam(
    "Business and Menagement",
    DateTime(2025, 11, 19, 18, 30, 0, 0, 0),
    rooms,
  );
  var advancedWebDesign = Exam(
    "Advanced Web Design",
    DateTime(2025, 11, 20, 12, 30, 0, 0, 0),
    rooms,
  );
  var math3 = Exam(
    "Mathematics 3",
    DateTime(2025, 11, 20, 17, 0, 0, 0, 0),
    rooms,
  );

  List<Exam> exams = [
    structuralProgramming,
    advancedWebDesign,
    advancedProgramming,
    introductionToComputing,
    digitization,
    interactiveApps,
    videGamePRogramming,
    databases,
    businessAndMAnagement,
    math3,
  ];

  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
