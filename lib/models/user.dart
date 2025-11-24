class User {
  final int? id;
  final String? phoneNumber;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? country;

  User({
    this.id,
    this.phoneNumber,
    this.firstName,
    this.lastName,
    this.email,
    this.country,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      phoneNumber: json['phone_number'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      country: json['country'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phone_number': phoneNumber,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'country': country,
    };
  }
}
