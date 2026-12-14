import 'package:slot_box/features/auth/domain/entities/user_role.dart';

class AppUser {
  final String uid;
  final String name;
  final String email;
  final UserRole role;
  final bool approved;

  AppUser({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
    required this.approved,
  });

  AppUser copyWith({
    String? uid,
    String? name,
    String? email,
    UserRole? role,
    bool? approved,
  }) {
    return AppUser(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      approved: approved ?? this.approved,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uid': uid,
      'name': name,
      'email': email,
      'role': role,
      'approved': approved,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map, String uid) {
    return AppUser(
      uid: map['uid'] as String,
      name: map['name'] ?? '',
      email: map['email'] as String,
      role: UserRole.values.byName(map['role']),
      approved: map['approved'] as bool,
    );
  }
}
