import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:note/core/ux/extensions/context_extensions.dart';
import 'package:note/features/calendar/ux/managers/calendar_provider.dart';
import 'package:note/features/calendar/ux/widgets/event_widget.dart';
import 'package:note/features/tasks/domain/entities/task.dart';
import 'package:note/features/tasks/ux/managers/tasks_provider.dart';
import 'package:provider/provider.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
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
              onValueChanged: (value) {
                context.read<CalendarProvider>().select(value.first);
              },
              value: [context.read<CalendarProvider>().selectedDate],
              config: CalendarDatePicker2Config(
                calendarType: CalendarDatePicker2Type.single,
                calendarViewMode: CalendarDatePicker2Mode.day,
                dayMaxWidth: context.screenSize.width * 0.07,
              ),
            ),
          ),
          Expanded(
            child: Consumer<TasksProvider>(
              builder: (context, tasks, _) {
                final events = tasks.activeTasks.where((t) => t.dueDate != null).toList();
                if (events.isEmpty) {
                  return const Center(child: Text('No events for this day'));
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: events.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final TaskEntity event = events[index];
                    return EventWidget(event: event);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
