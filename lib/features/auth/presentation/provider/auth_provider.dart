import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/features/auth/data/auth_impl_repository.dart';
import 'package:slot_box/features/auth/domain/entities/app_user.dart';
import 'package:slot_box/features/auth/domain/repository/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (_) => AuthImplRepository(),
);
final authStateProvider = StreamProvider<String?>((ref) {
  return ref.watch(authRepositoryProvider).watchAuthState();
});

final userProvider = StreamProvider<AppUser?>((ref) {
  final uid = ref.watch(authStateProvider).value;
  if (uid == null) return Stream.value(null);
  return ref.watch(authRepositoryProvider).watchUser(uid);
});
