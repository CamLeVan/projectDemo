class AppUser {
  final String id;
  final String email;
  final String displayName;
  final String token;

  AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.token,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'],
      email: json['email'],
      displayName: json['displayName'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'token': token,
    };
  }
}
