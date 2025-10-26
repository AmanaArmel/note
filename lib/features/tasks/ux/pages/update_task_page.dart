import 'package:flutter/material.dart';
import 'package:note/features/tasks/domain/entities/task.dart';
import 'package:note/features/tasks/ux/managers/tasks_provider.dart';
import 'package:provider/provider.dart';

class UpdateTaskPage extends StatefulWidget {
  const UpdateTaskPage({super.key, required this.task});
  final TaskEntity task;

  @override
  State<UpdateTaskPage> createState() => _UpdateTaskPageState();
}

class _UpdateTaskPageState extends State<UpdateTaskPage> {
  late TextEditingController _title;
  final List<TextEditingController> _itemCtrls = [];

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.task.title);
    for (final i in widget.task.items) {
      _itemCtrls.add(TextEditingController(text: i.text));
    }
  }

  @override
  void dispose() {
    _title.dispose();
    for (final c in _itemCtrls) c.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    widget.task.title = _title.text.trim();
    widget.task.items = _itemCtrls
        .map((c) => TaskItemEntity(text: c.text.trim(), completed: false))
        .where((i) => i.text.isNotEmpty)
        .toList();
    await context.read<TasksProvider>().updateTask(widget.task);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'List title', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            for (int i = 0; i < _itemCtrls.length; i++) ...[
              TextField(
                controller: _itemCtrls[i],
                decoration: InputDecoration(labelText: 'Item ${i + 1}', border: const OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
            ],
            OutlinedButton.icon(
              onPressed: () => setState(() => _itemCtrls.add(TextEditingController())),
              icon: const Icon(Icons.add),
              label: const Text('Add item'),
            ),
            FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save_outlined), label: const Text('Save Changes')),
          ],
        ),
      ),
    );
  }
}


