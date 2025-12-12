// Widget test: add a book through the UI and see it listed.
// Run: flutter test test/widget_add_book_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_manager/controllers/library_controller.dart';
import 'package:library_manager/data/in_memory_library_repository.dart';
import 'package:library_manager/ui/app.dart';
import 'package:provider/provider.dart';

Widget _bootstrap() {
  final repo = InMemoryLibraryRepository();
  final controller = LibraryController(repo);
  return ChangeNotifierProvider.value(
    value: controller,
    child: const LibraryApp(),
  );
}

void main() {
  testWidgets('Add book flow', (tester) async {
    await tester.pumpWidget(_bootstrap());
    await tester.pumpAndSettle();

    // Enter title and author
    await tester.enterText(find.byKey(const Key('bookTitleField')), 'Clean Architecture');
    await tester.enterText(find.byKey(const Key('bookAuthorField')), 'Robert C. Martin');

    // Tap add
    await tester.tap(find.byKey(const Key('addBookButton')));
    await tester.pumpAndSettle();

    // Expect the new book appears in the list
    expect(find.text('Clean Architecture'), findsOneWidget);
    expect(find.textContaining('Robert C. Martin'), findsOneWidget);
  });
}
