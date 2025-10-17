// lib/models/user.dart
import 'package:flutter/foundation.dart';

class User {
  final int? id;
  final String fullName;
  final String email;
  final String passwordHash;

  User({
    this.id,
    required this.fullName,
    required this.email,
    required this.passwordHash,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'passwordHash': passwordHash,
    };
  }

  factory User.fromMap(Map<String, Object?> map) {
    return User(
      id: map['id'] as int?,
      fullName: map['fullName'] as String,
      email: map['email'] as String,
      passwordHash: map['passwordHash'] as String,
    );
  }
}
