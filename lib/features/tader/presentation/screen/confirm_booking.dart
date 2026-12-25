import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/core/widgets/container_widget.dart';
import 'package:slot_box/features/booking/presentation/provider/booking_provider.dart';
import 'package:slot_box/features/listener/presentation/provider/listing_provider.dart';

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
            body: Column(
              children: [
                Text('Something went wrong'),
                IconButton(
                  onPressed: () {
                    ref.invalidate(listingProvider);
                  },
                  icon: Icon(Icons.refresh),
                ),
              ],
            ),
          );
        }
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.secondaryContainer,
                  radius: 25,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.secondary,
                    ),
                    child: Icon(
                      Icons.check,
                      color: AppColors.secondaryContainer,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Text('Booking Confirmed!', style: AppText.titleLg),
                Text(
                  'Your container space is reserved. You can now coordinate pickup with the provider.',
                  style: AppText.bodyMd,
                ),
                SizedBox(height: 10),
                containerWidget(
                  Column(
                    children: [
                      rowsStyle(
                        Text(
                          'Booking ID',
                          style: AppText.titleLg.copyWith(
                            color: AppColors.outline,
                          ),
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
                          style: AppText.bodyMd.copyWith(
                            color: AppColors.outline,
                          ),
                        ),
                        Row(
                          children: [
                            Text(container.fromCity, style: AppText.titleLg),
                            Icon(Icons.arrow_forward),
                            Text(container.fromCity, style: AppText.titleLg),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      rowsStyle(
                        Text(
                          'Departure',
                          style: AppText.bodyMd.copyWith(
                            color: AppColors.outline,
                          ),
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
                          style: AppText.bodyMd.copyWith(
                            color: AppColors.outline,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              '${container.spaceBooked}m³',
                              style: AppText.titleMd.copyWith(
                                color: AppColors.secondary,
                              ),
                            ),
                            Text('(${container.size})'),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      Divider(thickness: 0.4),
                      rowsStyle(
                        Text('Amount paid', style: AppText.titleMd),
                        Text(
                          NumberFormat.currency(
                            locale: 'en_IN',
                            symbol: '₹',
                            decimalDigits: 0,
                          ).format(container.amount),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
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
