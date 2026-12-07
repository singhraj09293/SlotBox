import 'package:slot_box/features/auth/domain/entities/app_user.dart';
import 'package:slot_box/features/auth/domain/entities/user_role.dart';

abstract class AuthRepository {
  Future<void> signInWithEmail({
    required String email,
    required String password,
    required UserRole role,
    required String name,
  });
  Future<void> login({required String email, required String password});
  Future<void> signOut();
  Stream<String?> watchAuthState();
  Stream<AppUser?> watchtUser(String uid);
}
