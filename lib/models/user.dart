class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.membershipTier,
    required this.location,
  });

  final String name;
  final String email;
  final String membershipTier;
  final String location;

  UserProfile copyWith({
    String? name,
    String? email,
    String? membershipTier,
    String? location,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      membershipTier: membershipTier ?? this.membershipTier,
      location: location ?? this.location,
    );
  }
}
