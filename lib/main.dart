import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:note/features/home/ux/pages/home_page.dart';
import 'package:provider/provider.dart';
import 'package:note/features/tasks/ux/managers/tasks_provider.dart';
import 'package:note/features/calendar/ux/managers/calendar_provider.dart';
import 'package:note/features/settings/ux/managers/settings_provider.dart';
import 'package:note/features/add_note/ux/managers/add_note_provider.dart';
import 'package:note/features/add_note/ux/managers/add_event_provider.dart';
import 'package:note/features/archive/ux/managers/archive_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr_FR', null);
  final tasksProvider = TasksProvider();
  await tasksProvider.init();
  runApp(MyApp(tasksProvider: tasksProvider));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.tasksProvider});

  final TasksProvider tasksProvider;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: tasksProvider),
        ChangeNotifierProvider(create: (_) => CalendarProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => AddNoteProvider()),
        ChangeNotifierProvider(create: (_) => AddEventProvider()),
        ChangeNotifierProvider(create: (_) => ArchiveProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: 'Flutter Demo',
            debugShowCheckedModeBanner: false,
            themeMode: settings.themeMode,
            theme: _buildLightTheme(settings.primarySeedColor),
            darkTheme: _buildDarkTheme(settings.primarySeedColor),
            home: const HomePage(),
          );
        },
      ),
    );
  }
}

ThemeData _buildLightTheme(Color seed) {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: Brightness.light,
    // Soft backdrop like the mock
    background: const Color(0xFFF4F4FB),
  );

  return ThemeData(
    colorScheme: colorScheme,
    scaffoldBackgroundColor: const Color(0xFFF4F4FB),
    useMaterial3: true,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black87,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: const CardThemeData(
      elevation: 0,
      color: Colors.white,
      margin: EdgeInsets.all(8),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
    ),
  );
}

ThemeData _buildDarkTheme(Color seed) {
  const Color darkBackground = Color(0xFF101316); // slightly darker scaffold
  const Color darkSurface = Color(0xFF1B1F24); // lighter surface for app bars/cards/nav

  final base = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: Brightness.dark,
  );
  final colorScheme = base.copyWith(
    background: darkBackground,
    surface: darkSurface,
  );

  return ThemeData(
    colorScheme: colorScheme,
    scaffoldBackgroundColor: darkBackground,
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkSurface,
      foregroundColor: Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: const CardThemeData(
      elevation: 0,
      color: darkSurface,
      margin: EdgeInsets.all(8),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
    ),
  );
}
