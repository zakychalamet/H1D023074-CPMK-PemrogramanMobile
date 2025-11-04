import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../controllers/tasks_controller.dart';
import '../../../data/models/task.dart';

class AddTaskView extends StatefulWidget {
  const AddTaskView({super.key});

  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
  final TextEditingController titleC = TextEditingController();
  final TextEditingController descC = TextEditingController();
  DateTime? deadline;
  String category = 'Pribadi';

  @override
  void dispose() {
    titleC.dispose();
    descC.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: deadline ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) setState(() => deadline = picked);
  }

  void _save() {
    if (titleC.text.trim().isEmpty || deadline == null) {
      Get.snackbar('Validasi', 'Judul dan tanggal wajib diisi');
      return;
    }
    final tasks = Get.find<TasksController>();
    tasks.addTask(
      TaskModel(
        id: const Uuid().v4(),
        title: titleC.text.trim(),
        description: descC.text.trim(),
        deadline: deadline!,
        category: category,
      ),
    );
    Get.back();
    Get.snackbar('Tersimpan', 'Tugas berhasil disimpan');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Tugas', style: TextStyle(fontWeight: FontWeight.w700))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Detail Tugas', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            TextField(
              controller: titleC,
              decoration: const InputDecoration(
                labelText: 'Judul Tugas',
                prefixIcon: Icon(Icons.title),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descC,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.notes_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => _pickDate(context),
              child: AbsorbPointer(
                child: TextField(
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: 'Tanggal Deadline',
                    hintText: deadline == null
                        ? 'Pilih tanggal'
                        : '${deadline!.day}/${deadline!.month}/${deadline!.year}',
                    suffixIcon: const Icon(Icons.calendar_today),
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            InputDecorator(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Kategori',
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: category,
                  items: const [
                    DropdownMenuItem(value: 'Pribadi', child: Text('Pribadi')),
                    DropdownMenuItem(value: 'Pekerjaan', child: Text('Pekerjaan')),
                    DropdownMenuItem(value: 'Kuliah', child: Text('Kuliah')),
                  ],
                  onChanged: (v) => setState(() => category = v ?? 'Pribadi'),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: const Text('Simpan'),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
            )
          ],
        ),
      ),
    );
  }
}


