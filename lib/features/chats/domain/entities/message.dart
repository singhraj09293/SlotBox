// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String id;
  final String senderId;
  final String text;
  final DateTime? sendAt;

  Message({
    required this.id,
    required this.senderId,
    required this.text,
    this.sendAt,
  });

  Message copyWith({
    String? id,
    String? senderId,
    String? text,
    DateTime? sendAt,
  }) {
    return Message(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      text: text ?? this.text,
      sendAt: sendAt ?? this.sendAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'senderId': senderId,
      'text': text,
      'sendAt': FieldValue.serverTimestamp(),
    };
  }

  factory Message.fromMap(Map<String, dynamic> map, String id) {
    return Message(
      id: id,
      senderId: map['senderId'] as String,
      text: map['text'] as String,
      sendAt: (map['sendAt'] as Timestamp?)?.toDate(),
    );
  }

}
