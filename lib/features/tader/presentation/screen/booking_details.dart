import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/core/widgets/container_widget.dart';
import 'package:slot_box/features/booking/domain/entities/booking.dart';
import 'package:slot_box/features/booking/presentation/provider/booking_provider.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_my_booking.dart';

class BookingDetails extends ConsumerStatefulWidget {
  final String id;
  const BookingDetails({super.key, required this.id});

  @override
  ConsumerState<BookingDetails> createState() => _BookingDetailsState();
}

class _BookingDetailsState extends ConsumerState<BookingDetails> {
  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(watchBookingProvider(widget.id));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Booking ${bookingCode(detail.value!.id)}',
          style: AppText.headlineMd,
        ),
      ),
      body: detail.when(
        data: (booking) {
          if (booking == null) {
            return Center(child: Text('Booking not found :('));
          }
          final now = DateTime.now();
          final today = DateTime(now.year, now.month, now.day);
          final isPast = booking.departureDate.isBefore(today);
          String subtitle = isPast ? 'Completed Booking' : 'Upcoming Booking';
          if (booking.paymentStatus == PaymentStatus.cancelled) {
            subtitle = 'Booking cancelled';
          } else if (booking.paymentStatus == PaymentStatus.pending) {
            subtitle = isPast ? 'Not Paid in Time' : 'Payment Pending';
          }
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15),
            child: Column(
              children: [
                containerWidget(
                  Column(
                    children: [
                      Row(
                        children: [
                          Text(booking.fromCity, style: AppText.headlineMd),
                          Icon(Icons.arrow_forward),
                          Text(booking.toCity, style: AppText.headlineMd),
                        ],
                      ),
                      SizedBox(height: 5),
                      Divider(
                        thickness: 0.5,
                        height: 24,
                        color: Colors.grey.shade300,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Departure Date', style: AppText.bodyMd),
                              SizedBox(height: 5),
                              Text(
                                DateFormat(
                                  'dd MMM yyy',
                                ).format(booking.departureDate),
                                style: AppText.titleMd,
                              ),
                              SizedBox(height: 7),
                              Text('Space Booked', style: AppText.bodyMd),
                              Text(
                                '${booking.spaceBooked} m³',
                                style: AppText.bodyMd.copyWith(
                                  color: AppColors.secondary,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Container Type'),
                              SizedBox(height: 5),
                              Text(
                                '${booking.size.label} ${booking.type.label}',
                                style: AppText.titleMd,
                              ),
                              SizedBox(height: 7),
                              Text('Total Paid', style: AppText.bodyMd),
                              Text(
                                NumberFormat.currency(
                                  locale: 'en_IN',
                                  symbol: '₹',
                                  decimalDigits: 0,
                                ).format(booking.amount),
                                style: AppText.titleMd,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        error: (e, st) {
          return Center(
            child: Column(
              children: [
                Text(firendlyError(e)),
                IconButton(
                  onPressed: () {
                    ref.invalidate(traderBookingProvider);
                  },
                  icon: Icon(Icons.refresh, color: AppColors.primary),
                ),
              ],
            ),
          );
        },
        loading: () {
          return Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        },
      ),
    );
  }
}
