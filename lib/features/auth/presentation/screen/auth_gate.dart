import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/auth/domain/entities/user_role.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_home.dart';
import 'package:slot_box/features/auth/presentation/screen/waiting_screen.dart';
import 'package:slot_box/features/auth/presentation/screen/welcome_screen.dart';
import 'package:slot_box/features/provider/presentation/screens/main_screen.dart';
import 'package:slot_box/features/provider/presentation/screens/provider_home.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_shell.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider);
    return user.when(
      data: (id) {
        if (id == null) {
          return WelcomeScreen();
        }
        final user = ref.watch(userProvider);
        return user.when(
          data: (v) {
            if (v == null) {
              return Scaffold(
                body: Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              );
            }
            if (v.approved == false && v.role == UserRole.provider) {
              return WaitingScreen();
            }
            if (v.approved == true && v.role == UserRole.provider) {
              return MainScreen();
            }
            return TraderShell();
          },
          error: (e, st) {
            return Scaffold(body: Center(child: Text(firendlyError(e))));
          },
          loading: () {
            return Scaffold(
              body: Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            );
          },
        );
      },
      error: (e, st) {
        return Scaffold(body: Center(child: Text(firendlyError(e))));
      },
      loading: () {
        return Scaffold(
          body: Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
        );
      },
    );
  }
}
