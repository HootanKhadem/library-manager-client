// Domain model: Member of the library
class Member {
  final String id;
  final String name;

  const Member({required this.id, required this.name});

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Member && other.id == id);

  @override
  int get hashCode => id.hashCode;
}

class NewMember {
  final String name;
  const NewMember({required this.name});
}
