import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';
import 'package:slot_box/features/booking/data/booking_impl_repository.dart';
import 'package:slot_box/features/booking/domain/entities/booking.dart';

final bookingRepoProvider = Provider<BookingImplRepository>((ref) {
  return BookingImplRepository();
});

final traderBookingProvider = StreamProvider<List<Booking>>((ref) {
  final uid = ref.watch(authStateProvider).value;
  if (uid == null) return Stream.value([]);
  return ref.watch(bookingRepoProvider).watchTraderBooking(uid);
});

final providerBookingProvider = StreamProvider<List<Booking>>((ref) {
  final uid = ref.watch(authStateProvider).value;
  if (uid == null) return Stream.value([]);
  return ref.watch(bookingRepoProvider).watchProviderBooking(uid);
});

final watchBookingProvider = StreamProvider.autoDispose
    .family<Booking?, String>((ref, id) {
      return ref.watch(bookingRepoProvider).watchBooking(id);
    });
