import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/tasks_controller.dart';

class TaskDetailView extends StatelessWidget {
  const TaskDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final Map args = Get.arguments ?? {};
    final String? taskId = args['id'];
    final TasksController ctrl = Get.find<TasksController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Tugas', style: TextStyle(fontWeight: FontWeight.w700))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          final task = taskId != null ? ctrl.getById(taskId) : null;
          final String title = task?.title ?? 'Judul Tugas';
          final String desc = task?.description ?? 'Deskripsi lengkap tugas secara statis.';
          final String date = task != null ? '${task.deadline.day}/${task.deadline.month}/${task.deadline.year}' : 'Tanggal';
          final bool isCompleted = task?.isCompleted ?? false;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800))),
                          Chip(
                            label: Text(isCompleted ? 'Selesai' : 'Aktif'),
                            backgroundColor: isCompleted ? Colors.green.withOpacity(0.15) : Colors.indigo.withOpacity(0.12),
                            labelStyle: TextStyle(color: isCompleted ? Colors.green : Colors.indigo),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(children: [
                        const Icon(Icons.event, size: 18, color: Colors.indigo),
                        const SizedBox(width: 6),
                        Text(date, style: const TextStyle(color: Colors.black87)),
                      ]),
                      const SizedBox(height: 14),
                      Text(desc, style: const TextStyle(fontSize: 16, height: 1.4)),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: taskId == null
                          ? null
                          : () {
                              ctrl.toggleComplete(taskId);
                              Get.snackbar('Berhasil', isCompleted ? 'Status dikembalikan' : 'Tugas ditandai selesai');
                            },
                      icon: Icon(isCompleted ? Icons.undo : Icons.check_circle_outline),
                      label: Text(isCompleted ? 'Batalkan Selesai' : 'Tandai Selesai'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: taskId == null
                          ? null
                          : () {
                              ctrl.deleteTask(taskId);
                              Get.back();
                              Get.snackbar('Dihapus', 'Tugas dihapus');
                            },
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Hapus'),
                    ),
                  ),
                ],
              )
            ],
          );
        }),
      ),
    );
  }
}


