import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:slot_box/features/auth/domain/entities/app_user.dart';
import 'package:slot_box/features/auth/domain/entities/user_role.dart';
import 'package:slot_box/features/auth/domain/repository/auth_repository.dart';

class AuthImplRepository implements AuthRepository {
  final _firestore = FirebaseFirestore.instance;
  @override
  Future<void> login({required String email, required String password}) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required UserRole role,
    required String name,
  }) async {
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    final uid = credential.user!.uid;
    await _firestore.collection('users').doc(uid).set({
      'name': name,
      'email': email,
      'role': role.name,
      'approved': role == UserRole.trader,
      'uid': uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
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
  Stream<AppUser?> watchUser(String uid) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .snapshots()
        .map((docs) {
          if (!docs.exists) return null;
          return AppUser.fromMap(docs.data()!, docs.id);
        });
  }

  @override
  Future<void> forgetpass(String email) async {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }
}
