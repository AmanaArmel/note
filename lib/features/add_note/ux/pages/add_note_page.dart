import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:note/features/tasks/ux/managers/tasks_provider.dart';
import 'package:note/features/tasks/domain/entities/task.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final TextEditingController _title = TextEditingController();
  final List<TextEditingController> _items = [TextEditingController()];

  @override
  void dispose() {
    _title.dispose();
    for (final c in _items) c.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final items = _items
        .map((c) => TaskItemEntity(text: c.text.trim()))
        .where((i) => i.text.isNotEmpty)
        .toList();
    if (_title.text.trim().isEmpty || items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Title and at least one item required')));
      return;
    }
    final task = TaskEntity(title: _title.text.trim(), items: items);
    await context.read<TasksProvider>().createTask(task);
    if (mounted) Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _title,
              decoration: const InputDecoration(
                labelText: 'List title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            for (int i = 0; i < _items.length; i++) ...[
              TextField(
                controller: _items[i],
                decoration: InputDecoration(
                  labelText: 'Item ${i + 1}',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
            ],
            OutlinedButton.icon(
              onPressed: () => setState(() => _items.add(TextEditingController())),
              icon: const Icon(Icons.add),
              label: const Text('Add item'),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.check),
              label: const Text('Create Task'),
            ),
          ],
        ),
      ),
    );
  }
}


