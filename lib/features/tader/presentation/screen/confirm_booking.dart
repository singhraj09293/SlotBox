import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/core/widgets/container_widget.dart';
import 'package:slot_box/features/booking/domain/entities/booking.dart';
import 'package:slot_box/features/booking/presentation/provider/booking_provider.dart';
import 'package:slot_box/features/listener/presentation/screens/my_booking.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_my_booking.dart';

class ConfirmBooking extends ConsumerStatefulWidget {
  final String id;
  const ConfirmBooking({super.key, required this.id});

  @override
  ConsumerState<ConfirmBooking> createState() => _ConfirmBookingState();
}

class _ConfirmBookingState extends ConsumerState<ConfirmBooking> {
  String bookingCode(String id) {
    final tail = id.length > 6 ? id.substring(id.length - 6) : id;
    return '#SB-${tail.toUpperCase()}';
  }

  @override
  Widget build(BuildContext context) {
    final containerAsync = ref.watch(watchBookingProvider(widget.id));
    return containerAsync.when(
      data: (container) {
        if (container == null) {
          return Scaffold(
            body: Center(
              child: Text('Booking not found', style: AppText.headlineMd),
            ),
          );
        }
        final isPaid = container.paymentStatus == PaymentStatus.paid;
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Center(
                child: Column(
                  children: [
                    Spacer(),
                    CircleAvatar(
                      backgroundColor: AppColors.secondaryContainer.withValues(
                        alpha: 0.3,
                      ),
                      radius: 43,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.success,
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          color: AppColors.secondaryContainer,
                          size: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      isPaid ? 'Booking Confirmed!' : 'Booking Reserved!',
                      style: AppText.headlineLg,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Your container space is reserved. You can now coordinate pickup with the provider.',
                      textAlign: TextAlign.center,
                      style: AppText.bodyMd,
                    ),
                    SizedBox(height: 20),
                    containerWidget(
                      Column(
                        children: [
                          rowsStyle(
                            Text(
                              'Booking ID',
                              style: AppText.titleLg
                            ),
                            Container(
                              padding: EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainer,
                              ),
                              child: Text(
                                bookingCode(container.id),
                                style: AppText.monoMd,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Divider(thickness: 0.4),
                          rowsStyle(
                            Text(
                              'Route',
                              style: AppText.bodyMd
                            ),
                            Row(
                              children: [
                                Text(
                                  container.fromCity,
                                  style: AppText.titleLg,
                                ),
                                Icon(Icons.arrow_forward),
                                Text(container.toCity, style: AppText.titleLg),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          rowsStyle(
                            Text(
                              'Departure',
                              style: AppText.bodyMd
                            ),
                            Text(
                              DateFormat(
                                'dd MMM yyyy',
                              ).format(container.departureDate),
                              style: AppText.titleLg,
                            ),
                          ),
                          SizedBox(height: 10),
                          rowsStyle(
                            Text(
                              'Space Booked',
                              style: AppText.bodyMd
                            ),
                            Row(
                              children: [
                                Text(
                                  '${container.spaceBooked}m³',
                                  style: AppText.titleMd.copyWith(
                                    color: AppColors.secondary,
                                  ),
                                ),
                                Text(
                                  '(${container.size.label})',
                                  style: AppText.titleMd.copyWith(
                                    color: AppColors.secondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Divider(thickness: 0.4),
                          rowsStyle(
                            Text(
                              isPaid ? 'Amount paid' : 'Amount has to pay',
                              style: AppText.titleMd,
                            ),
                            Text(
                              NumberFormat.currency(
                                locale: 'en_IN',
                                symbol: '₹',
                                decimalDigits: 0,
                              ).format(container.amount),
                              style: AppText.titleLg.copyWith(
                                color: AppColors.success,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => MyBooking()),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat, color: AppColors.onPrimary),
                          SizedBox(width: 10),
                          Text(
                            'Open Chat',
                            style: AppText.bodyMd.copyWith(
                              color: AppColors.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        side: BorderSide(color: AppColors.primary, width: 1),
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => TraderMyBooking()),
                        );
                      },
                      child: Text(
                        'View my booking',
                        style: AppText.bodyMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      error: (e, st) => Scaffold(body: Center(child: Text(firendlyError(e)))),
      loading: () => Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      ),
    );
  }
}

Widget rowsStyle(Widget text1, Widget text2) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [text1, text2],
  );
}
