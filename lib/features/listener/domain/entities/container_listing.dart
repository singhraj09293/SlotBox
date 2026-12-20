import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:slot_box/features/listener/domain/entities/container_types.dart';

class ContainerListing {
  final String id;
  final String providerId;
  final String providerName;
  final String fromCity;
  final String toPlace;
  final DateTime departureDate;
  final ContainerSize size;
  final ContainerTypes type;
  final double totalSpace;
  final double remainingSpace;
  final double pricePerM3;
  final DateTime? createdAt;
  final int transitDays;

  const ContainerListing({
    required this.id,
    required this.providerId,
    required this.providerName,
    required this.fromCity,
    required this.toPlace,
    required this.departureDate,
    required this.size,
    required this.type,
    required this.totalSpace,
    required this.remainingSpace,
    required this.pricePerM3,
    required this.createdAt,
    required this.transitDays,
  });
  factory ContainerListing.fromMap(Map<String, dynamic> map, String id) {
    return ContainerListing(
      id: id,
      providerId: map['providerId'] as String,
      providerName: map['providerName'] as String,
      fromCity: map['fromCity'] as String,
      toPlace: map['toPlace'] as String,
      departureDate: (map['departureDate'] as Timestamp).toDate(),
      size: ContainerSize.values.byName(map['size'] as String),
      type: ContainerTypes.values.byName(map['type'] as String),
      totalSpace: (map['totalSpace'] as num).toDouble(),
      remainingSpace: (map['remainingSpace'] as num).toDouble(),
      pricePerM3: (map['pricePerM3'] as num).toDouble(),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      transitDays: (map['transitDays'] as num?)?.toInt() ?? 24,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'providerId': providerId,
      'providerName': providerName,
      'fromCity': fromCity,
      'toPlace': toPlace,
      'departureDate': Timestamp.fromDate(departureDate),
      'size': size.name,
      'type': type.name,
      'totalSpace': totalSpace,
      'remainingSpace': remainingSpace,
      'pricePerM3': pricePerM3,
      'createdAt': FieldValue.serverTimestamp(),
      'transitDays':transitDays,
    };
  }

  ContainerListing copyWith({
    String? id,
    String? providerId,
    String? providerName,
    String? fromCity,
    String? toPlace,
    DateTime? departureDate,
    ContainerSize? size,
    ContainerTypes? type,
    double? totalSpace,
    double? remainingSpace,
    double? pricePerM3,
    DateTime? createdAt,
    int? transitDays,
  }) {
    return ContainerListing(
      id: id ?? this.id,
      providerId: providerId ?? this.providerId,
      providerName: providerName ?? this.providerName,
      fromCity: fromCity ?? this.fromCity,
      toPlace: toPlace ?? this.toPlace,
      departureDate: departureDate ?? this.departureDate,
      size: size ?? this.size,
      type: type ?? this.type,
      totalSpace: totalSpace ?? this.totalSpace,
      remainingSpace: remainingSpace ?? this.remainingSpace,
      pricePerM3: pricePerM3 ?? this.pricePerM3,
      createdAt: createdAt ?? this.createdAt,
      transitDays: transitDays ?? this.transitDays
    );
  }
}
