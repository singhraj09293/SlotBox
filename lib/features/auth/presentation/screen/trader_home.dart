import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';

class TraderHome extends ConsumerStatefulWidget {
  const TraderHome({super.key});

  @override
  ConsumerState<TraderHome> createState() => _TraderHomeState();
}

class _TraderHomeState extends ConsumerState<TraderHome> {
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
          child: Text('LogOut in'),
        ),
      ),
    );
  }
}
