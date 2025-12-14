import 'package:flutter/material.dart';
import 'package:library_manager/controllers/library_controller.dart';
import 'package:library_manager/models/book.dart';
import 'package:library_manager/models/loan.dart';
import 'package:library_manager/models/member.dart';
import 'package:provider/provider.dart';

class LoansPage extends StatefulWidget {
  const LoansPage({super.key});

  @override
  State<LoansPage> createState() => _LoansPageState();
}

class _LoansPageState extends State<LoansPage> {
  String? _selectedBookId;
  String? _selectedMemberId;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<LibraryController>();
    final books = controller.books;
    final members = controller.members;
    final loans = controller.loans;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Create a Loan', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          key: const Key('loanBookDropdown'),
                          initialValue: _selectedBookId,
                          items: [
                            for (final b in books)
                              DropdownMenuItem(value: b.id, child: Text(b.title)),
                          ],
                          onChanged: (v) => setState(() => _selectedBookId = v),
                          decoration: const InputDecoration(labelText: 'Book'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          key: const Key('loanMemberDropdown'),
                          initialValue: _selectedMemberId,
                          items: [
                            for (final m in members)
                              DropdownMenuItem(value: m.id, child: Text(m.name)),
                          ],
                          onChanged: (v) => setState(() => _selectedMemberId = v),
                          decoration: const InputDecoration(labelText: 'Member'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        key: const Key('createLoanButton'),
                        onPressed: (_selectedBookId != null && _selectedMemberId != null)
                            ? () async {
                                await controller.createLoan(
                                  bookId: _selectedBookId!,
                                  memberId: _selectedMemberId!,
                                );
                                setState(() {
                                  _selectedBookId = null;
                                  _selectedMemberId = null;
                                });
                              }
                            : null,
                        icon: const Icon(Icons.assignment_return),
                        label: const Text('Create'),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Card(
              child: ListView.separated(
                key: const Key('loansList'),
                itemCount: loans.length,
                itemBuilder: (context, i) => _LoanTile(
                  loan: loans[i],
                  book: books.firstWhere((b) => b.id == loans[i].bookId, orElse: () => const Book(id: '0', title: 'Unknown', author: '', isbn: '', publisher: '')),
                  member: members.firstWhere((m) => m.id == loans[i].memberId, orElse: () => const Member(id: '0', name: 'Unknown')),
                ),
                separatorBuilder: (_, _) => const Divider(height: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoanTile extends StatelessWidget {
  final Loan loan;
  final Book book;
  final Member member;

  const _LoanTile({required this.loan, required this.book, required this.member});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<LibraryController>();
    return ListTile(
      title: Text(book.title),
      subtitle: Text('for ${member.name} • ${loan.createdAt.toLocal()}'),
      trailing: IconButton(
        key: Key('deleteLoan_${loan.id}'),
        icon: const Icon(Icons.delete_outline),
        onPressed: () => controller.removeLoan(loan.id),
        tooltip: 'Delete Loan',
      ),
    );
  }
}
