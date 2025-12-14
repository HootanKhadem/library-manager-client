import 'package:flutter/material.dart';
import 'package:library_manager/ui/pages/books_page.dart';
import 'package:library_manager/ui/pages/loans_page.dart';
import 'package:library_manager/ui/pages/members_page.dart';

/// Flutter code sample for [NavigationBar].
///
class NavigationExample extends StatefulWidget {
  const NavigationExample({super.key});

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

class _NavigationExampleState extends State<NavigationExample> {
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        indicatorColor: Colors.amber,
        selectedIndex: currentPageIndex,
        destinations: const <Widget>[
          NavigationDestination(
            icon: Icon(Icons.menu_book),
            selectedIcon: Icon(Icons.menu_book_outlined),
            label: 'Books',
          ),
          NavigationDestination(
            icon:  Icon(Icons.group),
            selectedIcon: Icon(Icons.group_outlined),
            label: 'Members',
          ),
          NavigationDestination(
            icon:  Icon(Icons.assignment_return),
            selectedIcon: Icon(Icons.assignment_return_outlined),
            label: 'Loans',
          ),
        ],
      ),
      body: <Widget>[
        /// Books page
        BooksPage(),

        /// Members page
        MembersPage(),

        /// Loans page
        LoansPage(),
      ][currentPageIndex],
    );
  }
}
