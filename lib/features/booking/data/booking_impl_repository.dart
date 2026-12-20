import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:slot_box/features/booking/domain/entities/booking.dart';
import 'package:slot_box/features/booking/domain/repository/booking_repository.dart';

class BookingImplRepository extends BookingRepository {
  final _firestore = FirebaseFirestore.instance;
  final _collection = 'bookings';
  @override
  Future<Booking> createBooking(Booking booking) {
    // TODO: implement createBooking
    throw UnimplementedError();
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
