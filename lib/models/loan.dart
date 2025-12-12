// Domain model: Loan ties a Book to a Member.
// Keeping models small and immutable reduces accidental shared mutable state.
class Loan {
  final String id;
  final String bookId;
  final String memberId;
  final DateTime createdAt;

  const Loan({
    required this.id,
    required this.bookId,
    required this.memberId,
    required this.createdAt,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Loan && other.id == id);

  @override
  int get hashCode => id.hashCode;
}
