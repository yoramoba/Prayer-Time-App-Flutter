class AppUser {
  const AppUser({
    required this.id,
    required this.displayName,
    required this.email,
    this.photoUrl,
    this.gender = '',
    this.birthDate = '',
    this.phone = '',
    this.country = '',
  });

  final String id;
  final String displayName;
  final String email;
  final String? photoUrl;
  final String gender;
  final String birthDate;
  final String phone;
  final String country;

  AppUser copyWith({
    String? displayName,
    String? email,
    String? photoUrl,
    String? gender,
    String? birthDate,
    String? phone,
    String? country,
  }) {
    return AppUser(
      id: id,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      phone: phone ?? this.phone,
      country: country ?? this.country,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'displayName': displayName,
      'email': email,
      'photoUrl': photoUrl,
      'gender': gender,
      'birthDate': birthDate,
      'phone': phone,
      'country': country,
    };
  }

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'] as String,
      displayName: json['displayName'] as String,
      email: json['email'] as String,
      photoUrl: json['photoUrl'] as String?,
      gender: json['gender'] as String? ?? '',
      birthDate: json['birthDate'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      country: json['country'] as String? ?? '',
    );
  }
}
