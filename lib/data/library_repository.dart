import 'dart:async';

import 'package:library_manager/models/book.dart';
import 'package:library_manager/models/loan.dart';
import 'package:library_manager/models/member.dart';

/// Repository abstraction to keep data access behind an interface.
/// Best practice: program to interfaces so the UI and controller can be
/// tested in isolation, and the data store can be swapped later
/// (e.g., REST API, SQLite) without changing higher layers.
abstract class LibraryRepository {
  // Books
  Future<List<Book>> getBooks();
  Future<Book> addBook(NewBook input);
  Future<void> removeBook(String id);

  // Members
  Future<List<Member>> getMembers();
  Future<Member> addMember(NewMember input);
  Future<void> removeMember(String id);

  // Loans
  Future<List<Loan>> getLoans();
  Future<Loan> createLoan({required String bookId, required String memberId});
  Future<void> removeLoan(String id);
}
