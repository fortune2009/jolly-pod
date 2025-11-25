class User {
  final String token;
  final String phone;

  User({required this.token, required this.phone});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      token: json['data']['token'] ?? '',
      phone: json['data']['user']['phone_number'] ?? '',
    );
  }
}
