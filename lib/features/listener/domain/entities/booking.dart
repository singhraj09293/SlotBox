enum PaymentStatus { paid, pending, canceled }

class Booking {
  final String id;
  final String listingId;
  final String traderId;
  final String providerName;
  final String fromCity;
  final String toCity;
  final DateTime departureDate;
  final double spaceBooked;
  final double pricePerM3;
  final double amount;
  final PaymentStatus paymentStatus;
  final DateTime createdAt;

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
    required this.amount,
    required this.paymentStatus,
    required this.createdAt,
  });
}
