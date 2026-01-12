import 'package:flutter/material.dart';
import 'package:note/core/ux/extensions/context_extensions.dart';
import 'package:provider/provider.dart';
import 'package:note/features/tasks/ux/managers/tasks_provider.dart';
import 'package:note/features/tasks/domain/entities/task.dart';
import 'package:note/features/add_note/ux/managers/add_event_provider.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';

class AddEventPage extends StatelessWidget {
  const AddEventPage({super.key});

  Future<void> _save(BuildContext context) async {
    final provider = context.read<AddEventProvider>();
    final title = provider.title.trim();
    final date = provider.selectedDate;

    if (title.isEmpty || date == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Title and date are required')),
      );
      return;
    }

    final task = TaskEntity(
      title: title,
      items: [], // For now, we don't have items for events
      dueDate: date,
    );

    await context.read<TasksProvider>().createTask(task);
    if (context.mounted) {
      provider.reset();
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Event'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              onChanged: (value) =>
                  context.read<AddEventProvider>().setTitle(value),
              decoration: const InputDecoration(
                labelText: 'Event title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: EdgeInsets.only(top: context.screenSize.height * 0.05),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: CalendarDatePicker2(
                onValueChanged: (dates) {
                  context.read<AddEventProvider>().selectDate(dates.first);
                },
                value: [context.watch<AddEventProvider>().selectedDate].where((d) => d != null).toList().cast<DateTime>(),
                config: CalendarDatePicker2Config(
                  calendarType: CalendarDatePicker2Type.single,
                  calendarViewMode: CalendarDatePicker2Mode.day,
                  dayMaxWidth: context.screenSize.width * 0.07,
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                padding: const EdgeInsets.all(16),
              ),
              onPressed: () => _save(context),
              child: const Text('Save Event'),
            ),
          ],
        ),
      ),
    );
  }
}
