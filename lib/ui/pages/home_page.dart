import 'package:flutter/material.dart';
import 'package:library_manager/ui/style_constants.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 900;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeader(title: 'Previous Reading', onAction: () {}),
                    const SizedBox(height: 16),
                    _HorizontalBookList(),
                    const SizedBox(height: 32),
                    _SectionHeader(title: 'Subjects section', onAction: () {}),
                    const SizedBox(height: 16),
                    _SubjectsGrid(isMobile: isMobile),
                    const SizedBox(height: 32),
                    _SectionHeader(title: 'New books', onAction: () {}),
                    const SizedBox(height: 16),
                    _HorizontalBookList(),
                  ],
                ),
              ),
              if (!isMobile) ...[
                const SizedBox(width: 32),
                const Expanded(
                  flex: 1,
                  child: _RightSidebar(),
                ),
              ],
            ],
          ),
          if (isMobile) ...[
            const SizedBox(height: 32),
            const Divider(color: LibraryColors.cardBackground),
            const SizedBox(height: 32),
            const _RightSidebar(),
          ],
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onAction;

  const _SectionHeader({required this.title, required this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: LibraryStyles.headline),
        TextButton(
          onPressed: onAction,
          child: const Text('Filter \u2193', style: TextStyle(color: LibraryColors.accent)),
        ),
      ],
    );
  }
}

class _HorizontalBookList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            width: 150,
            margin: const EdgeInsets.only(right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: LibraryColors.cardBackground,
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: NetworkImage('https://via.placeholder.com/150x200'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text('Book Title $index', style: LibraryStyles.cardTitle),
                Text('Author Name', style: LibraryStyles.cardSubtitle),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SubjectsGrid extends StatelessWidget {
  final bool isMobile;
  const _SubjectsGrid({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final subjects = [
      {'name': 'Science', 'count': '1.2k', 'icon': Icons.science_outlined},
      {'name': 'Arts', 'count': '1.8k', 'icon': Icons.palette_outlined},
      {'name': 'Commerce', 'count': '230', 'icon': Icons.business_center_outlined},
      {'name': 'Design', 'count': '80', 'icon': Icons.design_services_outlined},
      {'name': 'Cooking', 'count': '180', 'icon': Icons.restaurant_outlined, 'active': true},
      {'name': 'Others', 'count': '900', 'icon': Icons.more_horiz_outlined},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isMobile ? 2 : 3,
        childAspectRatio: isMobile ? 2.0 : 2.5,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final subject = subjects[index];
        final isActive = subject['active'] == true;
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isActive ? LibraryColors.accent : LibraryColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                subject['icon'] as IconData, 
                color: isActive ? Colors.black : LibraryColors.accent,
                size: isMobile ? 20 : 24,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      subject['name'] as String, 
                      style: TextStyle(
                        color: isActive ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: isMobile ? 12 : 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${subject['count']} Books available', 
                      style: TextStyle(
                        color: isActive ? Colors.black54 : LibraryColors.textSecondary,
                        fontSize: isMobile ? 8 : 10,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RightSidebar extends StatelessWidget {
  const _RightSidebar();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SidebarSectionHeader(title: 'Popular books'),
        const SizedBox(height: 16),
        _PopularBooksSideGrid(),
        const SizedBox(height: 32),
        _SidebarSectionHeader(title: 'Writers and Authors'),
        const SizedBox(height: 16),
        _AuthorsSideList(),
      ],
    );
  }
}

class _SidebarSectionHeader extends StatelessWidget {
  final String title;
  const _SidebarSectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const Text('Show all', style: TextStyle(color: LibraryColors.accent, fontSize: 12)),
      ],
    );
  }
}

class _PopularBooksSideGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: LibraryColors.cardBackground,
            borderRadius: BorderRadius.circular(8),
            image: const DecorationImage(
              image: NetworkImage('https://via.placeholder.com/100x150'),
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}

class _AuthorsSideList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage('https://via.placeholder.com/100'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Author Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text('Writer & author', style: TextStyle(color: LibraryColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
              const Column(
                children: [
                  Text('76', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text('Books', style: TextStyle(color: LibraryColors.textSecondary, fontSize: 10)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
