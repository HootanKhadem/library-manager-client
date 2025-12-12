// Widget tests for Library Manager app.
// How to run tests from terminal:
//   flutter test
// How to run a single test file:
//   flutter test test/widget_test.dart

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
  testWidgets('Top navigation shows three tabs and switches pages', (tester) async {
    await tester.pumpWidget(_bootstrap());
    await tester.pumpAndSettle();

    expect(find.text('Books'), findsOneWidget);
    expect(find.text('Members'), findsOneWidget);
    expect(find.text('Loans'), findsOneWidget);

    // Books page is default; books list present
    expect(find.byKey(const Key('booksList')), findsOneWidget);

    // Switch to Members tab
    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('membersList')), findsOneWidget);

    // Switch to Loans tab
    await tester.tap(find.text('Loans'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('loansList')), findsOneWidget);
  });
}
