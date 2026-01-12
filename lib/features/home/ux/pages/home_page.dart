import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:note/features/tasks/ux/pages/tasks_page.dart';
import 'package:note/features/calendar/ux/pages/calendar_page.dart';
import 'package:note/features/settings/ux/pages/settings_page.dart';
import 'package:note/features/add_note/ux/pages/add_note_page.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:note/features/archive/ux/pages/archive_page.dart';

import '../../../add_note/ux/pages/add_event_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    TasksPage(),
    CalendarPage(),
    ArchivePage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dayOfWeek = DateFormat('EEEE', 'fr_FR').format(now);
    final monthAndYear = DateFormat('MMMM yyyy', 'fr_FR').format(now);

    return Scaffold(
      appBar: _currentIndex==1?null:AppBar(
        elevation: 0,
        toolbarHeight: 92,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        titleSpacing: 16,
        title: Text.rich(
          TextSpan(
            children: [
               TextSpan(
                text: "${now.day} ",
                style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
              ),
              TextSpan(
                text: "$dayOfWeek\n",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              TextSpan(
                text: monthAndYear,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(child: Icon(Icons.person)),
          ),
        ],
      ),
      body: _pages[_currentIndex],
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () async {
          await Navigator.of(context).push(
              _currentIndex==1
                  ?MaterialPageRoute(builder: (_) => const AddEventPage())
                  :MaterialPageRoute(builder: (_) => const AddNotePage()),
          );
        },
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: const [
          Icons.check_circle_outline,
          Icons.calendar_today_outlined,
          Icons.archive_outlined,
          Icons.settings_outlined,
        ],
        activeIndex: _currentIndex,
        gapLocation: GapLocation.center,
        notchSmoothness: NotchSmoothness.defaultEdge,
        leftCornerRadius: 24,
        rightCornerRadius: 24,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor ?? Theme.of(context).colorScheme.surface,
        activeColor: Theme.of(context).colorScheme.primary,
        inactiveColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}