import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';

class WaitingScreen extends ConsumerStatefulWidget {
  const WaitingScreen({super.key});

  @override
  ConsumerState<WaitingScreen> createState() => _WaitingScreenState();
}

class _WaitingScreenState extends ConsumerState<WaitingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await ref.read(authRepositoryProvider).signOut();
            if (!context.mounted) return;
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
          child: Text('LogOut'),
        ),
      ),
    );
  }
}
