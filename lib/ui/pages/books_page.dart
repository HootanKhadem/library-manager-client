import 'package:flutter/material.dart';
import 'package:library_manager/controllers/library_controller.dart';
import 'package:library_manager/models/book.dart';
import 'package:provider/provider.dart';

/// Books page shows a simple form and a list.
/// Best practices used here:
/// - Keep controllers in Provider so widgets stay rebuild-only and testable.
/// - Use TextEditingController for form fields and dispose them in State.
class BooksPage extends StatefulWidget {
  const BooksPage({super.key});

  @override
  State<BooksPage> createState() => _BooksPageState();
}

class _BooksPageState extends State<BooksPage> {
  final _titleCtrl = TextEditingController();
  final _authorCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _authorCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<LibraryController>();
    final books = controller.books;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Add a Book', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    TextFormField(
                      key: const Key('bookTitleField'),
                      controller: _titleCtrl,
                      decoration: const InputDecoration(labelText: 'Title'),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter a title' : null,
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      key: const Key('bookAuthorField'),
                      controller: _authorCtrl,
                      decoration: const InputDecoration(labelText: 'Author'),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter an author' : null,
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton.icon(
                        key: const Key('addBookButton'),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            await controller.addBook(_titleCtrl.text, _authorCtrl.text);
                            _titleCtrl.clear();
                            _authorCtrl.clear();
                          }
                        },
                        icon: const Icon(Icons.add),
                        label: const Text('Add'),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Card(
              child: ListView.separated(
                key: const Key('booksList'),
                itemCount: books.length,
                itemBuilder: (context, i) => _BookTile(book: books[i]),
                separatorBuilder: (_, __) => const Divider(height: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BookTile extends StatelessWidget {
  final Book book;
  const _BookTile({required this.book});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<LibraryController>();
    return ListTile(
      title: Text(book.title),
      subtitle: Text('by ${book.author}'),
      trailing: IconButton(
        key: Key('deleteBook_${book.id}'),
        icon: const Icon(Icons.delete_outline),
        onPressed: () => controller.removeBook(book.id),
        tooltip: 'Delete Book',
      ),
    );
  }
}
