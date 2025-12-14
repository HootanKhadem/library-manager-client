// Repository unit tests.
// Run: flutter test test/repository_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:library_manager/data/in_memory_library_repository.dart';
import 'package:library_manager/models/book.dart';
import 'package:library_manager/models/member.dart';

void main() {
  test('InMemoryLibraryRepository adds and lists books', () async {
    final repo = InMemoryLibraryRepository();
    expect((await repo.getBooks()).length, 0);

    final b = await repo.addBook(const NewBook(title: '1984', author: 'Orwell', isbn: '1209370123', publisher: 'publisher'));
    expect(b.id.isNotEmpty, true);
    final books = await repo.getBooks();
    expect(books, contains(b));
  });

  test('InMemoryLibraryRepository adds members and creates loan', () async {
    final repo = InMemoryLibraryRepository();
    final book = await repo.addBook(const NewBook(title: 'Dune', author: 'Herbert', isbn: '1203970912', publisher: 'publisher'));
    final member = await repo.addMember(const NewMember(name: 'Alice'));
    final loan = await repo.createLoan(bookId: book.id, memberId: member.id);
    final loans = await repo.getLoans();
    expect(loans, contains(loan));
  });
}
