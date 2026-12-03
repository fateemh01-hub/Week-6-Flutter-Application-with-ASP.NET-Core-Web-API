class AuthUser {
  final String id;
  final String fullName;
  final String email;

  const AuthUser({
    required this.id,
    required this.fullName,
    required this.email,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
    );
  }
}

class AuthResponse {
  final String token;
  final DateTime? expiration;
  final AuthUser user;

  const AuthResponse({
    required this.token,
    required this.expiration,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'] as String,
      expiration: DateTime.tryParse(
        json['expiration']?.toString() ?? '',
      ),
      user: AuthUser.fromJson(
        Map<String, dynamic>.from(json['user']),
      ),
    );
  }
}