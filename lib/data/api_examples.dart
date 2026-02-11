import 'dart:convert';

import 'package:http/http.dart' as http;

/// Example of managing API calls in a Library Management System.
///
/// This file provides patterns for both synchronous and asynchronous calls.
/// In a real app, these would be part of a Repository or Service layer.

class ApiService {
  final String baseUrl = 'https://api.example.com/v1';

  // ==========================================
  // 1. Asynchronous API Calls (Real-world)
  // ==========================================

  /// Fetch books asynchronously.
  /// Best practice: Use a Future with generic types and handle errors.
  Future<List<Map<String, dynamic>>> fetchBooksAsync() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/books'));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<Map<String, dynamic>>();
      } else {
        throw Exception('Failed to load books: ${response.statusCode}');
      }
    } catch (e) {
      // Log error or rethrow
      print('Error fetching books: $e');
      rethrow;
    }
  }

  /// Create a book asynchronously.
  Future<void> createBookAsync(Map<String, dynamic> bookData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/books'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(bookData),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to create book');
    }
  }

  // ==========================================
  // 2. Synchronous "API" Calls (Mocking/Caching)
  // ==========================================

  /// Sometimes you need synchronous access to already fetched data.
  /// This is often handled by a Store or Cache.
  
  List<Map<String, dynamic>> _cachedBooks = [];

  /// Returns books immediately from memory.
  /// Use cases: UI state that needs instant updates, or offline-first logic.
  List<Map<String, dynamic>> getCachedBooksSync() {
    return List.unmodifiable(_cachedBooks);
  }

  /// Example of a synchronous update to local state after an API call.
  void updateCacheSync(List<Map<String, dynamic>> newBooks) {
    _cachedBooks = newBooks;
  }

  /// A mock synchronous call for local-only testing or simple logic.
  /// Note: Real network requests CANNOT be truly synchronous in Flutter's 
  /// UI thread as it would block the interface.
  Map<String, dynamic> findBookByIdSync(String id) {
    return _cachedBooks.firstWhere(
      (book) => book['id'] == id,
      orElse: () => throw Exception('Book not found'),
    );
  }
}

/// Best Practices for API Integration:
/// 1. Separation of Concerns: Keep API logic in a Service/Repository class.
/// 2. Error Handling: Always use try-catch and provide meaningful error messages.
/// 3. Immutability: Return unmodifiable lists or immutable models.
/// 4. Typing: Use models (like the Book class) instead of raw Maps for type safety.
/// 5. Loading States: UI should handle 'loading', 'success', and 'error' states.
