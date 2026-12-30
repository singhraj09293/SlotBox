import 'package:slot_box/features/chats/domain/entities/message.dart';

abstract class MessageRepository {
  Future<void> sendMessage(String bookingId, Message message);
  Stream<List<Message>> watchMessage(String bookingId);
}
