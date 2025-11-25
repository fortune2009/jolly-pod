class Publisher {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? companyName;
  final String? email;
  final String? profileImageUrl;
  final String? createdAt;
  final String? updatedAt;

  Publisher({
    this.id,
    this.firstName,
    this.lastName,
    this.companyName,
    this.email,
    this.profileImageUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory Publisher.fromJson(Map<String, dynamic> json) {
    return Publisher(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      companyName: json['company_name'],
      email: json['email'],
      profileImageUrl: json['profile_image_url'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
