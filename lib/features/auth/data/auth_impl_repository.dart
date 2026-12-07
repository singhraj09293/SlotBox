import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:slot_box/features/auth/domain/entities/app_user.dart';
import 'package:slot_box/features/auth/domain/entities/user_role.dart';
import 'package:slot_box/features/auth/domain/repository/auth_repository.dart';

class AuthImplRepository implements AuthRepository {
  @override
  Future<void> login({required String email, required String password}) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> signInWithEmail({
    required String email,
    required String password,
    required UserRole role,
    required String name,
  }) async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Stream<String?> watchAuthState() {
    return FirebaseAuth.instance.authStateChanges().map((e) => e?.uid);
  }

  @override
  Stream<AppUser?> watchtUser(String uid) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .snapshots()
        .map((docs) {
          if (!docs.exists) return null;
          return AppUser.fromMap(docs.data()!, docs.id);
        });
  }
}
