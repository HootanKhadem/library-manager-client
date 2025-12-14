import 'dart:async';

import 'package:library_manager/data/library_repository.dart';
import 'package:library_manager/models/book.dart';
import 'package:library_manager/models/loan.dart';
import 'package:library_manager/models/member.dart';

/// Simple in-memory repository implementation for learning and tests.
class InMemoryLibraryRepository implements LibraryRepository {
  final List<Book> _books = [];
  final List<Member> _members = [];
  final List<Loan> _loans = [];
  int _idCounter = 0;

  String _nextId() => (++_idCounter).toString();

  Future<T> _delay<T>(T value) async {
    // A tiny delay simulates async I/O, helping you write async-ready code.
    await Future<void>.delayed(const Duration(milliseconds: 10));
    return value;
  }

  // Books
  @override
  Future<List<Book>> getBooks() => _delay(List.unmodifiable(_books));

  @override
  Future<Book> addBook(NewBook input) async {
    final book = Book(id: _nextId(), title: input.title, author: input.author, isbn: input.isbn, publisher: input.publisher);
    _books.add(book);
    return _delay(book);
  }

  @override
  Future<void> removeBook(String id) async {
    _books.removeWhere((b) => b.id == id);
    // Also remove loans tied to this book to keep data consistent.
    _loans.removeWhere((l) => l.bookId == id);
    await _delay(null);
  }

  // Members
  @override
  Future<List<Member>> getMembers() => _delay(List.unmodifiable(_members));

  @override
  Future<Member> addMember(NewMember input) async {
    final member = Member(id: _nextId(), name: input.name);
    _members.add(member);
    return _delay(member);
  }

  @override
  Future<void> removeMember(String id) async {
    _members.removeWhere((m) => m.id == id);
    _loans.removeWhere((l) => l.memberId == id);
    await _delay(null);
  }

  // Loans
  @override
  Future<List<Loan>> getLoans() => _delay(List.unmodifiable(_loans));

  @override
  Future<Loan> createLoan({required String bookId, required String memberId}) async {
    // Basic guard: ensure referenced entities exist.
    final hasBook = _books.any((b) => b.id == bookId);
    final hasMember = _members.any((m) => m.id == memberId);
    if (!hasBook || !hasMember) {
      throw StateError('Invalid book or member');
    }
    final loan = Loan(
      id: _nextId(),
      bookId: bookId,
      memberId: memberId,
      createdAt: DateTime.now(),
    );
    _loans.add(loan);
    return _delay(loan);
  }

  @override
  Future<void> removeLoan(String id) async {
    _loans.removeWhere((l) => l.id == id);
    await _delay(null);
  }
}
