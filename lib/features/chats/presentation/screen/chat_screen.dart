import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';
import 'package:slot_box/features/chats/presentation/provider/message_provider.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String id;
  const ChatScreen({super.key, required this.id});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    final chats = ref.watch(messageProvider(widget.id));
    return chats.when(
      data: () {},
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
