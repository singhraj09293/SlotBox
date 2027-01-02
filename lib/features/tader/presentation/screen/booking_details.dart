import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/core/widgets/container_widget.dart';
import 'package:slot_box/features/booking/domain/entities/booking.dart';
import 'package:slot_box/features/booking/presentation/provider/booking_provider.dart';
import 'package:slot_box/features/chats/presentation/screen/chat_screen.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_my_booking.dart';

class BookingDetails extends ConsumerStatefulWidget {
  final String id;
  const BookingDetails({super.key, required this.id});

  @override
  ConsumerState<BookingDetails> createState() => _BookingDetailsState();
}

class _BookingDetailsState extends ConsumerState<BookingDetails> {
  final _razorpay = Razorpay();

  Future<void> _cancelBooking(Booking booking) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Cancel Booking'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('Yes, cancel'),
          ),
        ],
      ),
    );
    if (yes != null || !mounted) return;
    try {
      await ref.read(bookingRepoProvider).cancelBooking(booking);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(firendlyError(e))));
    }
  }

  @override
  initState() {
    super.initState();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _onSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _onError);
  }

  void _pay(Booking booking) {
    _razorpay.open({
      'key': const String.fromEnvironment('APIKEY'), // apni test Key ID
      'amount': (booking.amount * 100).round(), // paise
      'name': 'Slotbox',
      'description': '${booking.fromCity} to ${booking.toCity}',
    });
  }

  Future<void> _onSuccess(PaymentSuccessResponse res) async {
    try {
      await ref.read(bookingRepoProvider).markPaid(widget.id);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(firendlyError(e))));
    }
  }

  void _onError(PaymentFailureResponse res) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Failed Payment!')));
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(watchBookingProvider(widget.id));
    final booking = detail.value; // loading mein null
    String subtitle = '';
    bool isPast = false;

    if (booking != null) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      isPast = booking.departureDate.isBefore(today);
      subtitle = isPast ? 'Completed Booking' : 'Upcoming Booking';

      if (booking.paymentStatus == PaymentStatus.cancelled) {
        subtitle = 'Booking Cancelled';
      } else if (booking.paymentStatus == PaymentStatus.pending) {
        subtitle = isPast ? 'Not Paid in Time' : 'Payment Pending';
      }
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Booking ${bookingCode(widget.id)}',
          style: AppText.headlineMd.copyWith(fontSize: 20),
        ),
        actions: [
          if (booking != null)
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: statusBadge(booking.paymentStatus, isPast: isPast),
            ),
        ],
      ),
      body: detail.when(
        data: (booking) {
          if (booking == null) {
            return Center(child: Text('Booking not found :('));
          }
          final isPaid = booking.paymentStatus == PaymentStatus.paid;
          final canPay =
              booking.paymentStatus == PaymentStatus.pending && !isPast;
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
                SizedBox(height: 20),
                containerWidget(
                  Row(
                    spacing: 12,
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.primary,
                        child: Text(
                          initalName(booking.providerName),
                          style: AppText.titleLg.copyWith(
                            color: AppColors.onPrimary,
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(booking.providerName, style: AppText.titleLg),
                          Text(
                            'Logistic Provider +9190233902',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: AppText.bodyMd.copyWith(fontSize: 13),
                          ),
                        ],
                      ),
                      Spacer(),
                      Row(
                        spacing: 8,
                        children: [
                          Icon(Icons.star, color: Colors.amber.shade600),
                          Text(
                            '4.9',
                            style: AppText.titleMd.copyWith(
                              color: Colors.amber.shade800,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Spacer(),
                if (isPaid || canPay)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (isPaid) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ChatScreen(
                                id: booking.id,
                                name: booking.providerName,
                              ),
                            ),
                          );
                        } else {
                          _pay(booking);
                        }
                      },
                      icon: Icon(
                        isPaid ? Icons.chat : Icons.payment_outlined,
                        color: AppColors.onPrimary,
                      ),
                      label: Text(
                        isPaid ? 'Open Chat' : 'Pay Now',
                        style: AppText.bodyMd.copyWith(
                          color: AppColors.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                if (canPay) ...[
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6,
                    children: [
                      const Icon(Icons.lock_outline, size: 14),
                      Text(
                        'Chat unlocks after payment',
                        style: AppText.bodyMd.copyWith(
                          fontSize: 13,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
                if (canPay)
                  TextButton(
                    onPressed: () => _cancelBooking(booking),
                    child: Text(
                      'Cancel Booking',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                const SizedBox(height: 10),
                if (booking.paymentStatus == PaymentStatus.paid && isPast)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: AppColors.primary, width: 1),
                    ),
                    onPressed: () {},
                    child: Row(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, color: Colors.amber.shade600),
                        Text(
                          'Rate Provider',
                          style: AppText.bodyMd.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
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
                    ref.invalidate(watchBookingProvider(widget.id));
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

String initalName(String name) {
  final parts = name.trim().split(' ');
  String result = '';
  if (parts.first.isNotEmpty) {
    result = parts.first[0];
  }
  if (parts.length > 1) {
    result = result + parts.last[0];
  }
  return result.toUpperCase();
}
