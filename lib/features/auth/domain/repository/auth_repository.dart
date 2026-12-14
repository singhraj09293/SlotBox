import 'package:slot_box/features/auth/domain/entities/app_user.dart';
import 'package:slot_box/features/auth/domain/entities/user_role.dart';

abstract class AuthRepository {
  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required UserRole role,
    required String name,
  });
  Future<void> login({required String email, required String password});
  Future<void> signOut();
  Stream<String?> watchAuthState();
  Stream<AppUser?> watchUser(String uid);
  Future<void> forgetpass(String email);
}
