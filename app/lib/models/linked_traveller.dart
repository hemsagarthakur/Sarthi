/// A traveller linked to a caretaker. Linking and sharing consent arrive in
/// 3F; this is only what the caretaker screens list and select.
class LinkedTraveller {
  const LinkedTraveller({required this.id, required this.name});

  final String id;
  final String name;

  @override
  bool operator ==(Object other) =>
      other is LinkedTraveller && other.id == id && other.name == name;

  @override
  int get hashCode => Object.hash(id, name);
}
