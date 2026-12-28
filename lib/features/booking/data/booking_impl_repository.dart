import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:slot_box/features/booking/domain/entities/booking.dart';
import 'package:slot_box/features/booking/domain/repository/booking_repository.dart';
import 'package:slot_box/features/listener/domain/entities/container_types.dart';

String lastStep = '-';

class BookingImplRepository extends BookingRepository {
  final _firestore = FirebaseFirestore.instance;
  final _collection = 'bookings';
  @override
  Future<Booking> createBooking(Booking booking) async {
    final listingRef = _firestore.collection('listing').doc(booking.listingId);
    final bookingRef = _firestore.collection(_collection).doc();

    // 1. Read the listing from the server
    final snapshot = await listingRef.get(
      const GetOptions(source: Source.server),
    );

    // 2. Checks
    if (!snapshot.exists) {
      throw Exception('Listing not found');
    }
    if (booking.spaceBooked <= 0) {
      throw Exception('Enter a valid space');
    }
    final data = snapshot.data()!;
    final remaining = (data['remainingSpace'] as num).toDouble();
    if (remaining < booking.spaceBooked) {
      throw Exception('Only $remaining m³ left');
    }

    // 3. Build the booking from the listing
    final price = (data['pricePerM3'] as num).toDouble();
    final newBooking = booking.copyWith(
      id: bookingRef.id,
      providerId: data['providerId'] as String,
      providerName: data['providerName'] as String,
      fromCity: data['fromCity'] as String,
      toCity: data['toPlace'] as String,
      departureDate: (data['departureDate'] as Timestamp).toDate(),
      pricePerM3: price,
      amount: booking.spaceBooked * price * 1.05,
      paymentStatus: PaymentStatus.pending,
      size: ContainerSize.values.byName(data['size'] as String),
    );

    // 4. Save both together
    final batch = _firestore.batch();
    batch.set(bookingRef, newBooking.toMap());
    batch.update(listingRef, {
      'remainingSpace': FieldValue.increment(-booking.spaceBooked),
    });
    await batch.commit();

    return newBooking;
  }

  @override
  Stream<Booking?> watchBooking(String id) {
    return _firestore.collection(_collection).doc(id).snapshots().map((q) {
      final data = q.data();
      if (data == null) return null;
      return Booking.fromMap(data, id);
    });
  }

  @override
  Stream<List<Booking>> watchProviderBooking(String providerId) {
    return _firestore
        .collection(_collection)
        .where('providerId', isEqualTo: providerId)
        .snapshots()
        .map((b) {
          return b.docs.map((doc) {
            return Booking.fromMap(doc.data(), doc.id);
          }).toList();
        });
  }

  @override
  Stream<List<Booking>> watchTraderBooking(String traderId) {
    return _firestore
        .collection(_collection)
        .where('traderId', isEqualTo: traderId)
        .snapshots()
        .map((b) {
          return b.docs.map((doc) {
            return Booking.fromMap(doc.data(), doc.id);
          }).toList();
        });
  }
}
