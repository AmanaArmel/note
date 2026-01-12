import 'package:flutter/material.dart';
import 'package:note/features/tasks/ux/widgets/task_widget.dart';
import 'package:provider/provider.dart';
import 'package:note/features/tasks/ux/managers/tasks_provider.dart';
import 'package:note/features/tasks/domain/entities/task.dart';
import 'package:note/features/tasks/ux/pages/update_task_page.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TasksProvider>(
      builder: (context, tasks, _) {
        final list = tasks.activeTasks.where((t) => t.dueDate == null).toList();
        if (list.isEmpty) {
          return const Center(child: Text('No active tasks'));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final TaskEntity t = list[index];
            return TaskWidget(
              title: t.title,
              dateLabel: '${t.createdAt.day.toString().padLeft(2, '0')} ${_monthName(t.createdAt)} ${t.createdAt.year}',
              items: [
                for (final i in t.items) TaskItem(text: i.text, completed: i.completed),
              ],
              onMenu: (action) async {
                if (action == 'delete') {
                  await context.read<TasksProvider>().deleteTask(t);
                } else if (action == 'archive') {
                  await context.read<TasksProvider>().archiveTask(t);
                } else if (action == 'update') {
                  if (!context.mounted) return;
                  await Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => UpdateTaskPage(task: t)),
                  );
                }
              },
            );
          },
        );
      },
    );
  }
}

String _monthName(DateTime d) {
  const names = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  return names[d.month - 1];
}
