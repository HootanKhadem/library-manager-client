import 'package:flutter/foundation.dart';
import 'package:library_manager/data/library_repository.dart';
import 'package:library_manager/models/book.dart';
import 'package:library_manager/models/loan.dart';
import 'package:library_manager/models/member.dart';

/// Application/business logic layer exposing state for the UI.
/// Best practice: Keep widgets “dumb” and put mutations here so it’s easier
/// to unit‑test behavior separately from rendering.
class LibraryController extends ChangeNotifier {
  final LibraryRepository _repo;

  LibraryController(this._repo);

  List<Book> _books = const [];
  List<Member> _members = const [];
  List<Loan> _loans = const [];
  bool _loading = false;

  List<Book> get books => _books;
  List<Member> get members => _members;
  List<Loan> get loans => _loans;
  bool get isLoading => _loading;

  Future<void> refreshAll() async {
    _loading = true;
    notifyListeners();
    try {
      final results = await Future.wait([
        _repo.getBooks(),
        _repo.getMembers(),
        _repo.getLoans(),
      ]);
      _books = results[0] as List<Book>;
      _members = results[1] as List<Member>;
      _loans = results[2] as List<Loan>;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  // Book actions
  Future<void> addBook(String title, String author, String isbn, String publisher, [String? picture]) async {
    final newBook = NewBook(
      title: title.trim(),
      author: author.trim(),
      isbn: isbn.trim(),
      publisher: publisher,
      picture: picture,
    );
    final created = await _repo.addBook(newBook);
    _books = [..._books, created];
    notifyListeners();
  }

  Future<void> removeBook(String id) async {
    await _repo.removeBook(id);
    _books = _books.where((b) => b.id != id).toList(growable: false);
    _loans = _loans.where((l) => l.bookId != id).toList(growable: false);
    notifyListeners();
  }

  // Member actions
  Future<void> addMember(String name) async {
    if (name.trim().isEmpty) return;
    final created = await _repo.addMember(NewMember(name: name.trim()));
    _members = [..._members, created];
    notifyListeners();
  }

  Future<void> removeMember(String id) async {
    await _repo.removeMember(id);
    _members = _members.where((m) => m.id != id).toList(growable: false);
    _loans = _loans.where((l) => l.memberId != id).toList(growable: false);
    notifyListeners();
  }

  // Loan actions
  Future<void> createLoan({required String bookId, required String memberId}) async {
    final loan = await _repo.createLoan(bookId: bookId, memberId: memberId);
    _loans = [..._loans, loan];
    notifyListeners();
  }

  Future<void> removeLoan(String id) async {
    await _repo.removeLoan(id);
    _loans = _loans.where((l) => l.id != id).toList(growable: false);
    notifyListeners();
  }
}
