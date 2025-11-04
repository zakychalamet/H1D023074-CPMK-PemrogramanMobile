import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:get/get.dart';
import '../../../controllers/tasks_controller.dart';

class CalendarView extends StatefulWidget {
  const CalendarView({super.key});

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kalender Tugas', style: TextStyle(fontWeight: FontWeight.w700))),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Builder(
          builder: (_) {
            final TasksController tasksCtrl = Get.find<TasksController>();
            return Obx(() {
              // Access the observable list here to register dependency
              final tasks = tasksCtrl.tasks.toList();
              return TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: focusedDay,
                selectedDayPredicate: (day) => isSameDay(selectedDay, day),
                onDaySelected: (sel, foc) => setState(() {
                  selectedDay = sel;
                  focusedDay = foc;
                }),
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: TextStyle(fontWeight: FontWeight.w700),
                ),
                calendarStyle: const CalendarStyle(
                  markerDecoration: BoxDecoration(color: Colors.indigo, shape: BoxShape.circle),
                  todayDecoration: BoxDecoration(color: Colors.indigoAccent, shape: BoxShape.circle),
                  selectedDecoration: BoxDecoration(color: Colors.indigo, shape: BoxShape.circle),
                ),
                eventLoader: (day) {
                  return tasks
                      .where((t) => t.deadline.year == day.year && t.deadline.month == day.month && t.deadline.day == day.day)
                      .toList();
                },
              );
            });
          },
        ),
      ),
    );
  }
}


