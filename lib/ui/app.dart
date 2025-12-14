import 'package:flutter/material.dart';
import 'package:library_manager/controllers/library_controller.dart';
import 'package:library_manager/ui/components/navigation_bar.dart';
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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const _HomeTabs(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class _HomeTabs extends StatelessWidget {
  const _HomeTabs();

  @override
  Widget build(BuildContext context) {
    // return DefaultTabController(
    //   length: 3,
    //   child: Scaffold(
    //     appBar: AppBar(
    //       title: const Text('Library Manager'),
    //       bottom: const TabBar(
    //         tabs: [
    //           Tab(text: 'Books', icon: Icon(Icons.menu_book_outlined)),
    //           Tab(text: 'Members', icon: Icon(Icons.group_outlined)),
    //           Tab(text: 'Loans', icon: Icon(Icons.assignment_return_outlined)),
    //         ],
    //       ),
    //     ),
    //     body: const TabBarView(
    //       children: [
    //         BooksPage(),
    //         MembersPage(),
    //         LoansPage(),
    //       ],
    //     ),
    //   ),
    // );
    return NavigationExample(key: Key("value"));
  }
}
