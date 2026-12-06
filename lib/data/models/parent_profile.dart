/// Represents the authenticated parent profile in the Parent App.
class ParentProfile {
  const ParentProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.initials,
  });

  final String id;
  final String name;
  final String email;
  final String phone;
  final String initials;

  ParentProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? initials,
  }) {
    return ParentProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      initials: initials ?? this.initials,
    );
  }
}
