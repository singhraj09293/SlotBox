import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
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
  @override
  Widget build(BuildContext context) {
    final chats = ref.watch(messageProvider(widget.id));
    return chats.when(
      data: (chat) {
        return Scaffold(
          appBar: AppBar(
            title: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(child: Text(initalName(widget.name))),
                Text(widget.name, style: AppText.titleLg),
              ],
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    return Container();
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 5),
                  itemCount: chat.length,
                ),
              ),
            ],
          ),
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
