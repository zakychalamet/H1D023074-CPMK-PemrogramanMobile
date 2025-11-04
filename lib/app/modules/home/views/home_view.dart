import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../../controllers/tasks_controller.dart';
import '../../../data/models/task.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Taskly', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            tooltip: 'Kalender',
            onPressed: () => Get.toNamed(Routes.calendar),
          )
        ],
      ),
      body: GetX<TasksController>(
        init: Get.find<TasksController>(),
        builder: (ctrl) {
          final List<TaskModel> today = ctrl.todayTasks;
          final List<TaskModel> others = ctrl.otherTasks;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Tugas Hari Ini', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  Text('Hari ini', style: TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 8),
              if (today.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.inbox_outlined, color: Colors.grey),
                      SizedBox(width: 10),
                      Expanded(child: Text('Tidak ada tugas hari ini.', style: TextStyle(color: Colors.grey))),
                    ],
                  ),
                )
              else
                ...today.map((t) => Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        leading: CircleAvatar(
                          backgroundColor: t.isCompleted ? Colors.green.withOpacity(0.15) : Colors.indigo.withOpacity(0.15),
                          child: Icon(
                            t.isCompleted ? Icons.check_rounded : Icons.radio_button_unchecked,
                            color: t.isCompleted ? Colors.green : Colors.indigo,
                          ),
                        ),
                        title: Text(
                          t.title,
                          style: TextStyle(
                            decoration: t.isCompleted ? TextDecoration.lineThrough : null,
                            color: t.isCompleted ? Colors.grey : null,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(t.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                        trailing: const Chip(label: Text('Hari ini')),
                        onTap: () => Get.toNamed(Routes.taskDetail, arguments: {'id': t.id}),
                      ),
                    )),
              const SizedBox(height: 16),
              const Text('Tugas Lainnya', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              if (others.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.inbox_outlined, color: Colors.grey),
                      SizedBox(width: 10),
                      Expanded(child: Text('Belum ada tugas lainnya.', style: TextStyle(color: Colors.grey))),
                    ],
                  ),
                )
              else
                ...others.map((t) => Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        leading: CircleAvatar(
                          backgroundColor: t.isCompleted ? Colors.green.withOpacity(0.15) : Colors.indigo.withOpacity(0.15),
                          child: Icon(
                            t.isCompleted ? Icons.check_rounded : Icons.radio_button_unchecked,
                            color: t.isCompleted ? Colors.green : Colors.indigo,
                          ),
                        ),
                        title: Text(
                          t.title,
                          style: TextStyle(
                            decoration: t.isCompleted ? TextDecoration.lineThrough : null,
                            color: t.isCompleted ? Colors.grey : null,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: Chip(label: Text('${t.deadline.day}/${t.deadline.month}')),
                        onTap: () => Get.toNamed(Routes.taskDetail, arguments: {'id': t.id}),
                      ),
                    )),
              const SizedBox(height: 80),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(Routes.addTask),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Tugas'),
      ),
    );
  }
}


