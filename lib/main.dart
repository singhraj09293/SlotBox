import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/core/theme/app_theme.dart';
import 'package:slot_box/features/auth/presentation/screen/auth_gate.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_home.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_shell.dart';
import 'package:slot_box/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: TraderShell(),
    );
  }
}
