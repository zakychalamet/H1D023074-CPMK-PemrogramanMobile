import 'package:get/get.dart';
import '../data/models/task.dart';

class TasksController extends GetxController {
  final RxList<TaskModel> tasks = <TaskModel>[
    TaskModel(
      id: 't1',
      title: 'Belajar GetX Routing',
      description: 'Menyelesaikan setup navigasi dan struktur project.',
      deadline: DateTime.now(),
      category: 'Kuliah',
    ),
    TaskModel(
      id: 't2',
      title: 'Rancang UI Add Task',
      description: 'Mendesain form tambah tugas.',
      deadline: DateTime.now().add(const Duration(days: 1)),
      category: 'Pribadi',
    ),
  ].obs;

  void addTask(TaskModel task) {
    tasks.add(task);
  }

  void deleteTask(String id) {
    tasks.removeWhere((t) => t.id == id);
  }

  void toggleComplete(String id, {bool? value}) {
    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      tasks[index].isCompleted = value ?? !tasks[index].isCompleted;
      tasks.refresh();
    }
  }

  TaskModel? getById(String id) {
    return tasks.firstWhereOrNull((t) => t.id == id);
  }

  List<TaskModel> get todayTasks {
    final now = DateTime.now();
    return tasks.where((t) => _isSameDate(t.deadline, now)).toList();
  }

  List<TaskModel> get otherTasks {
    final now = DateTime.now();
    return tasks.where((t) => !_isSameDate(t.deadline, now)).toList();
  }

  bool _isSameDate(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
}


