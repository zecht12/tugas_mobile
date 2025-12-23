import 'dart:convert';

class UserModel {
  final String email;
  final String token;
  UserModel({required this.email, required this.token});

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'token': token,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      email: map['email'] ?? '',
      token: map['token'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) => UserModel.fromMap(json.decode(source));
}