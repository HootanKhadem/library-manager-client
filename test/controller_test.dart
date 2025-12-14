// Controller unit tests.
// Run: flutter test test/controller_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:library_manager/controllers/library_controller.dart';
import 'package:library_manager/data/in_memory_library_repository.dart';

void main() {
  test('LibraryController add book/member and create loan', () async {
    final controller = LibraryController(InMemoryLibraryRepository());

    await controller.refreshAll();
    expect(controller.books, isEmpty);
    expect(controller.members, isEmpty);
    expect(controller.loans, isEmpty);

    await controller.addBook('Clean Code', 'Robert C. Martin', "12309571", "publisher");
    await controller.addMember('Bob');

    expect(controller.books.length, 1);
    expect(controller.members.length, 1);

    final bookId = controller.books.first.id;
    final memberId = controller.members.first.id;

    await controller.createLoan(bookId: bookId, memberId: memberId);
    expect(controller.loans.length, 1);
    expect(controller.loans.first.bookId, bookId);
    expect(controller.loans.first.memberId, memberId);
  });
}
