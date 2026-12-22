class UserProfile {
  const UserProfile({
    required this.displayName,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.bio,
  });

  /// Data contoh sesuai desain.
  static const sample = UserProfile(
    displayName: 'Raja Burger',
    fullName: 'Nama Pengguna',
    email: 'example@gmail.com',
    phone: '+62xxxxxxxx',
    password: '***********',
    bio: 'Burger itu enak',
  );

  final String displayName;
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String bio;

  UserProfile copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? password,
    String? bio,
  }) => UserProfile(
    displayName: displayName,
    fullName: fullName ?? this.fullName,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    password: password ?? this.password,
    bio: bio ?? this.bio,
  );
}
