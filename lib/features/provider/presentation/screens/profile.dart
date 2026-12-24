import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';

class Profile extends ConsumerWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: IconButton(
          onPressed: () {
            ref.read(authRepositoryProvider).signOut();
          },
          icon: const Icon(Icons.logout),
        ),
      ),
    );
  }
}
