import 'package:flutter/material.dart';
import 'package:library_manager/ui/pages/books_page.dart';
import 'package:library_manager/ui/pages/home_page.dart';
import 'package:library_manager/ui/pages/members_page.dart';
import 'package:library_manager/ui/style_constants.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const BooksPage(),
    const MembersPage(),
    // Add LoansPage here if needed
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 800;

    return Scaffold(
      drawer: isMobile
          ? Drawer(
              backgroundColor: LibraryColors.sidebarBackground,
              child: _SideNavContent(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) {
                  setState(() => _selectedIndex = index);
                  Navigator.pop(context);
                },
              ),
            )
          : null,
      body: Row(
        children: [
          if (!isMobile)
            _SideNav(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() => _selectedIndex = index);
              },
            ),
          Expanded(
            child: Column(
              children: [
                _TopBar(isMobile: isMobile),
                Expanded(child: _pages[_selectedIndex]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SideNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const _SideNav({
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      color: LibraryColors.sidebarBackground,
      child: _SideNavContent(
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
      ),
    );
  }
}

class _SideNavContent extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const _SideNavContent({
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        const Icon(Icons.library_books, color: LibraryColors.accent, size: 32),
        const SizedBox(height: 40),
        _NavIcon(
          icon: Icons.dashboard_outlined,
          isSelected: selectedIndex == 0,
          onTap: () => onDestinationSelected(0),
        ),
        _NavIcon(
          icon: Icons.book_outlined,
          isSelected: selectedIndex == 1,
          onTap: () => onDestinationSelected(1),
        ),
        _NavIcon(
          icon: Icons.people_outline,
          isSelected: selectedIndex == 2,
          onTap: () => onDestinationSelected(2),
        ),
        const Spacer(),
        _NavIcon(icon: Icons.settings_outlined, isSelected: false, onTap: () {}),
        _NavIcon(icon: Icons.logout, isSelected: false, onTap: () {}),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _NavIcon extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavIcon({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        width: double.infinity,
        decoration: BoxDecoration(
          border: isSelected 
              ? const Border(left: BorderSide(color: LibraryColors.accent, width: 3)) 
              : null,
        ),
        child: Icon(
          icon, 
          color: isSelected ? LibraryColors.accent : LibraryColors.textSecondary,
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final bool isMobile;
  const _TopBar({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          const Text('Library', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          if (!isMobile) ...[
            const SizedBox(width: 40),
            const Text('Books', style: TextStyle(color: LibraryColors.textSecondary, fontSize: 16)),
            const SizedBox(width: 20),
            const Text('Authors', style: TextStyle(color: LibraryColors.textSecondary, fontSize: 16)),
          ],
          const Spacer(),
          Flexible(
            flex: isMobile ? 1 : 0,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: LibraryColors.searchBarBackground,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: TextStyle(color: LibraryColors.textSecondary, fontSize: 14),
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: LibraryColors.textSecondary, size: 18),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          if (!isMobile) ...[
            const Icon(Icons.notifications_none, color: LibraryColors.textSecondary),
            const SizedBox(width: 10),
            const Icon(Icons.mail_outline, color: LibraryColors.textSecondary),
            const SizedBox(width: 20),
          ],
          const CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage('https://via.placeholder.com/150'),
          ),
        ],
      ),
    );
  }
}
