import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:slot_box/features/listener/domain/entities/container_types.dart';

enum PaymentStatus { paid, pending, cancelled }

class Booking {
  final String id;
  final String listingId;
  final String traderId;
  final String providerName;
  final String traderName;
  final String providerId;
  final String fromCity;
  final String toCity;
  final ContainerSize size;
  final ContainerTypes type;
  final DateTime departureDate;
  final double spaceBooked;
  final double pricePerM3;
  final double amount;
  final PaymentStatus paymentStatus;
  final DateTime? createdAt;
  final DateTime? expireAt;

  Booking({
    required this.id,
    required this.listingId,
    required this.traderId,
    required this.providerName,
    required this.fromCity,
    required this.toCity,
    required this.departureDate,
    required this.spaceBooked,
    required this.pricePerM3,
    required this.type,
    required this.amount,
    required this.paymentStatus,
    required this.createdAt,
    required this.size,
    this.expireAt,
    required this.traderName,
    required this.providerId,
  });
  factory Booking.fromMap(Map<String, dynamic> map, String id) {
    return Booking(
      id: id,
      listingId: map['listingId'] as String,
      providerId: map['providerId'] as String,
      traderId: map['traderId'] as String,
      providerName: map['providerName'] as String,
      traderName: map['traderName'] as String,
      fromCity: map['fromCity'] as String,
      toCity: map['toCity'] as String,
      departureDate: (map['departureDate'] as Timestamp).toDate(),
      size: ContainerSize.values.byName((map['size'] as String?) ?? 'ft20'),
      type: ContainerTypes.values.byName((map['type'] as String?) ?? 'general'),
      spaceBooked: (map['spaceBooked'] as num).toDouble(),
      pricePerM3: (map['pricePerM3'] as num).toDouble(),
      amount: (map['amount'] as num).toDouble(),
      paymentStatus: PaymentStatus.values.byName(map['paymentStatus']),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      expireAt: (map['expireAt'] as Timestamp?)?.toDate(),
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'listingId': listingId,
      'providerId': providerId,
      'traderId': traderId,
      'providerName': providerName,
      'traderName': traderName,
      'fromCity': fromCity,
      'toCity': toCity,
      'departureDate': Timestamp.fromDate(departureDate),
      'spaceBooked': spaceBooked,
      'pricePerM3': pricePerM3,
      'amount': amount,
      'size': size.name,
      'type': type.name,
      'paymentStatus': paymentStatus.name,
      'createdAt': FieldValue.serverTimestamp(),
      'expireAt': Timestamp.fromDate(
        DateTime.now().add(const Duration(minutes: 15)),
      ),
    };
  }

  Booking copyWith({
    String? id,
    String? listingId,
    String? traderId,
    String? providerName,
    String? traderName,
    String? providerId,
    String? fromCity,
    String? toCity,
    DateTime? departureDate,
    double? spaceBooked,
    double? pricePerM3,
    double? amount,
    PaymentStatus? paymentStatus,
    DateTime? createdAt,
    DateTime? expireAt,
    ContainerSize? size,
    ContainerTypes? type,
  }) {
    return Booking(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      traderId: traderId ?? this.traderId,
      providerName: providerName ?? this.providerName,
      traderName: traderName ?? this.traderName,
      providerId: providerId ?? this.providerId,
      fromCity: fromCity ?? this.fromCity,
      toCity: toCity ?? this.toCity,
      departureDate: departureDate ?? this.departureDate,
      spaceBooked: spaceBooked ?? this.spaceBooked,
      pricePerM3: pricePerM3 ?? this.pricePerM3,
      amount: amount ?? this.amount,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      createdAt: createdAt ?? this.createdAt,
      expireAt: expireAt ?? this.expireAt,
      size: size ?? this.size,
      type: type ?? this.type,
    );
  }
}
