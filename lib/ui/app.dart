import 'package:flutter/material.dart';
import 'package:library_manager/controllers/library_controller.dart';
import 'package:library_manager/ui/pages/main_layout.dart';
import 'package:library_manager/ui/style_constants.dart';
import 'package:provider/provider.dart';

/// Root app widget.
///
/// Best practice highlights:
/// - Single source of truth for theme and navigation is here.
/// - Use a [StatefulWidget] only when you need lifecycle (initState) logic.
///   We use it to trigger an initial load via the controller.
class LibraryApp extends StatefulWidget {
  const LibraryApp({super.key});

  @override
  State<LibraryApp> createState() => _LibraryAppState();
}

class _LibraryAppState extends State<LibraryApp> {
  @override
  void initState() {
    super.initState();
    // Trigger an initial data load. Doing it here decouples data
    // from widget constructors and keeps tests straightforward.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LibraryController>().refreshAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Library Manager',
      theme: ThemeData(
        scaffoldBackgroundColor: LibraryColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: LibraryColors.accent,
          brightness: Brightness.dark,
          background: LibraryColors.background,
          surface: LibraryColors.cardBackground,
        ),
        textTheme: TextTheme(
          headlineMedium: LibraryStyles.headline,
          titleMedium: LibraryStyles.cardTitle,
          bodyMedium: LibraryStyles.subheadline,
        ),
        useMaterial3: true,
      ),
      home: const MainLayout(),
      debugShowCheckedModeBanner: false,
    );
  }
}

