import 'package:slot_box/features/booking/domain/entities/booking.dart';

abstract class BookingRepository {
  Future<Booking> createBooking(Booking booking);
  Stream<List<Booking>> watchTraderBooking(String traderId);
  Stream<List<Booking>> watchProviderBooking(String providerId);
  Stream<Booking?> watchBooking(String id);
  Future<void> markPaid(String bookingId);
  Future<void> cancelBooking(Booking booking);
}
