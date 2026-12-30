import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/features/chats/data/message_repository_impl.dart';
import 'package:slot_box/features/chats/domain/entities/message.dart';

final messageRepoProvider = Provider((ref) {
  return MessageRepositoryImpl();
});
final messageProvider = StreamProvider.autoDispose
    .family<List<Message>, String>((ref, id) {
      final repo = ref.watch(messageRepoProvider);
      return repo.watchMessage(id);
    });
