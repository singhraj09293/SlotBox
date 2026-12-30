import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';
import 'package:slot_box/features/chats/domain/entities/message.dart';
import 'package:slot_box/features/chats/presentation/provider/message_provider.dart';
import 'package:slot_box/features/tader/presentation/screen/booking_details.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String id;
  final String name;
  const ChatScreen({super.key, required this.id, required this.name});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final message = TextEditingController();
  void _sendMessage() async {
    final text = message.text.trim();
    final uid = ref.read(authStateProvider).value;
    if (text.isEmpty || uid == null) return;
    message.clear();
    await ref
        .read(messageRepoProvider)
        .sendMessage(widget.id, Message(id: '', senderId: uid, text: text));
  }

  @override
  void dispose() {
    message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chats = ref.watch(messageProvider(widget.id));
    final uid = ref.watch(authStateProvider).value;
    return Scaffold(
      backgroundColor: const Color(0xffF9F9FD),
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white, // scroll par colour na badle
        shape: const Border(bottom: BorderSide(color: Color(0xffE5E5EA))),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 8,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primary,
              child: Text(
                initalName(widget.name),
                style: AppText.titleLg.copyWith(color: AppColors.onPrimary),
              ),
            ),

            Text(widget.name, style: AppText.titleLg),
          ],
        ),
      ),
      body: Column(
        children: [
          // 1. Messages List
          Expanded(
            child: chats.when(
              data: (chat) {
                return ListView.separated(
                  reverse: true,
                  padding: const EdgeInsets.all(12),
                  itemCount: chat.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final msg = chat[index];
                    final isme = msg.senderId == uid;

                    return Align(
                      alignment: isme
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: isme
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.sizeOf(context).width * 0.75,
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: isme
                                  ? AppColors.primary
                                  : AppColors.surfaceContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              msg.text,
                              style: AppText.bodyMd.copyWith(
                                color: isme
                                    ? AppColors.onPrimary
                                    : AppColors.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          if (msg.sendAt == null)
                            Icon(
                              Icons.access_time,
                              color: AppColors.primary,
                              size: 12,
                            )
                          else
                            Text(
                              DateFormat('hh:mm a').format(msg.sendAt!),
                              style: AppText.bodyMd.copyWith(fontSize: 10),
                            ),
                        ],
                      ),
                    );
                  },
                );
              },
              error: (e, st) => Center(child: Text(firendlyError(e))),
              loading: () => Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: TextField(
                      controller: message,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: 'Type a message..',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.outline,
                            width: 1.3,
                          ),
                        ),
                      ),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: AppColors.primary,
                    radius: 22,
                    child: IconButton(
                      onPressed: _sendMessage,
                      icon: Icon(Icons.send, color: AppColors.onPrimary),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
