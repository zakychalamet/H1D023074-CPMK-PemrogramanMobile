class TaskModel {
  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.deadline,
    this.category,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String description;
  final DateTime deadline;
  final String? category;
  bool isCompleted;
}


