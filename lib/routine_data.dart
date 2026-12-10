import 'package:flutter/material.dart';

class RoutineTask {
  RoutineTask({
    required this.title,
    required this.time,
    required this.category,
    required this.date,
    this.isDone = false,
  });

  final String title;
  final TimeOfDay time;
  final String category;
  final DateTime date;
  bool isDone;
}

class RoutineStore {
  RoutineStore._();

  static final List<RoutineTask> tasks = [
    RoutineTask(
      title: 'Planejar a semana',
      time: const TimeOfDay(hour: 9, minute: 0),
      category: 'Trabalho',
      date: DateUtils.dateOnly(DateTime.now()),
    ),
    RoutineTask(
      title: 'Pausa para caminhar',
      time: const TimeOfDay(hour: 12, minute: 30),
      category: 'Bem-estar',
      date: DateUtils.dateOnly(DateTime.now()),
    ),
    RoutineTask(
      title: 'Separar um tempo para leitura',
      time: const TimeOfDay(hour: 18, minute: 0),
      category: 'Pessoal',
      date: DateUtils.dateOnly(DateTime.now()),
    ),
  ];

  static List<RoutineTask> tasksFor(DateTime date) {
    final day = DateUtils.dateOnly(date);
    final result =
        tasks.where((task) => DateUtils.isSameDay(task.date, day)).toList()
          ..sort((a, b) {
            final aMinutes = a.time.hour * 60 + a.time.minute;
            final bMinutes = b.time.hour * 60 + b.time.minute;
            return aMinutes.compareTo(bMinutes);
          });
    return result;
  }

  static String formatTime(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
}
