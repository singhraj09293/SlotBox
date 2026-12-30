import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:slot_box/features/chats/domain/entities/message.dart';
import 'package:slot_box/features/chats/domain/repository/message_repository.dart';

class MessageRepositoryImpl extends MessageRepository {
  final _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _message(String bookingId) {
    return _firestore
        .collection('bookings')
        .doc(bookingId)
        .collection('messages');
  }

  @override
  Future<void> sendMessage(String bookingId, Message message) async {
    await _message(bookingId).add(message.toMap());
  }

  @override
  Stream<List<Message>> watchMessage(String bookingId) {
    return _message(
      bookingId,
    ).orderBy('sendAt', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((docs) {
        return Message.fromMap(docs.data(), docs.id);
      }).toList();
    });
  }
}
