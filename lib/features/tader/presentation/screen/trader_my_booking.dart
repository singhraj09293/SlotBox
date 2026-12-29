import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/core/widgets/container_widget.dart';
import 'package:slot_box/features/booking/domain/entities/booking.dart';
import 'package:slot_box/features/booking/presentation/provider/booking_provider.dart';
import 'package:slot_box/features/tader/presentation/screen/booking_details.dart';

class TraderMyBooking extends StatefulWidget {
  const TraderMyBooking({super.key});

  @override
  State<TraderMyBooking> createState() => _TraderMyBookingState();
}

class _TraderMyBookingState extends State<TraderMyBooking> {
  bool isCompleted = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Bookings', style: AppText.headlineMd)),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 15),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 7),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() {
                        isCompleted = false;
                      }),
                      child: Center(
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 15,
                          ),
                          decoration: BoxDecoration(
                            color: isCompleted
                                ? AppColors.surfaceContainer
                                : Colors.white,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Text(
                            'Upcoming',
                            style: AppText.titleLg.copyWith(
                              color: isCompleted
                                  ? AppColors.onSurface
                                  : AppColors.primary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() {
                        isCompleted = true;
                      }),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 15,
                        ),
                        decoration: BoxDecoration(
                          color: isCompleted
                              ? Colors.white
                              : AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Text(
                          'Completed',
                          style: AppText.titleLg.copyWith(
                            color: isCompleted
                                ? AppColors.primary
                                : AppColors.onSurface,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(child: isCompleted ? Completed() : UpComing()),
          ],
        ),
      ),
    );
  }
}

class UpComing extends ConsumerStatefulWidget {
  const UpComing({super.key});

  @override
  ConsumerState<UpComing> createState() => _UpComingState();
}

class _UpComingState extends ConsumerState<UpComing> {
  @override
  Widget build(BuildContext context) {
    final upcomingContainer = ref.watch(traderBookingProvider);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return upcomingContainer.when(
      data: (booking) {
        final upComing = booking
            .where(
              (t) =>
                  !t.departureDate.isBefore(today) &&
                  t.paymentStatus != PaymentStatus.cancelled,
            )
            .toList();
        if (upComing.isEmpty) {
          return Center(
            child: Text('No Upcoming booking!', style: AppText.labelLg),
          );
        }
        return ListView.separated(
          itemBuilder: (context, index) {
            final con = upComing[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => BookingDetails(id: con.id)),
              ),
              child: containerWidget(
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(bookingCode(con.id)),
                        statusBadge(con.paymentStatus),
                      ],
                    ),

                    Row(
                      children: [
                        Text(con.fromCity, style: AppText.headlineMd),
                        SizedBox(width: 3),
                        Icon(Icons.arrow_forward, size: 26),
                        SizedBox(width: 3),
                        Text(con.toCity, style: AppText.headlineMd),
                      ],
                    ),

                    Divider(
                      thickness: 0.5,
                      height: 24,
                      color: Colors.grey.shade300,
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          '${con.spaceBooked.round()} m³  •',
                          style: AppText.bodyMd.copyWith(fontSize: 18),
                        ),
                        SizedBox(width: 7),
                        Text(
                          DateFormat('dd MMM yyyy').format(con.departureDate),
                          style: AppText.bodyMd.copyWith(fontSize: 18),
                        ),
                        Spacer(),
                        Text(
                          NumberFormat.currency(
                            locale: 'en_IN',
                            symbol: '₹',
                            decimalDigits: 0,
                          ).format(con.amount),
                          style: AppText.titleLg.copyWith(fontSize: 20),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (context, index) => SizedBox(height: 10),
          itemCount: upComing.length,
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
    );
  }
}

class Completed extends ConsumerStatefulWidget {
  const Completed({super.key});

  @override
  ConsumerState<Completed> createState() => _CompletedState();
}

class _CompletedState extends ConsumerState<Completed> {
  @override
  Widget build(BuildContext context) {
    final completed = ref.watch(traderBookingProvider);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return completed.when(
      data: (booking) {
        final complete = booking
            .where(
              (b) =>
                  b.departureDate.isBefore(today) ||
                  b.paymentStatus == PaymentStatus.cancelled,
            )
            .toList();
        if (complete.isEmpty) {
          return Center(
            child: Text('No Completed booking yet!', style: AppText.labelLg),
          );
        }
        return ListView.separated(
          itemBuilder: (context, index) {
            final com = complete[index];
            return containerWidget(
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(bookingCode(com.id)),
                      statusBadge(com.paymentStatus, isPast: true),
                    ],
                  ),

                  Row(
                    children: [
                      Text(com.fromCity, style: AppText.headlineMd),
                      SizedBox(width: 3),
                      Icon(Icons.arrow_forward, size: 26),
                      SizedBox(width: 3),
                      Text(com.toCity, style: AppText.headlineMd),
                    ],
                  ),

                  Divider(
                    thickness: 0.5,
                    height: 24,
                    color: Colors.grey.shade300,
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Text(
                        '${com.spaceBooked.round()} m³  •',
                        style: AppText.bodyMd.copyWith(fontSize: 18),
                      ),
                      SizedBox(width: 7),
                      Text(
                        DateFormat('dd MMM yyyy').format(com.departureDate),
                        style: AppText.bodyMd.copyWith(fontSize: 18),
                      ),
                      Spacer(),
                      Text(
                        NumberFormat.currency(
                          locale: 'en_IN',
                          symbol: '₹',
                          decimalDigits: 0,
                        ).format(com.amount),
                        style: AppText.titleLg.copyWith(fontSize: 20),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) => SizedBox(height: 10),
          itemCount: complete.length,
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
    );
  }
}

Widget statusBadge(PaymentStatus status, {bool isPast = false}) {
  Color bgColor = const Color(0xffFEF3C7); // pending
  Color textColor = AppColors.warning;
  String label = 'Pending';

  if (status == PaymentStatus.paid) {
    bgColor = AppColors.secondaryContainer;
    textColor = AppColors.success;
    label = 'Paid';
  } else if (status == PaymentStatus.cancelled) {
    bgColor = Colors.red.shade50;
    textColor = Colors.red.shade700;
    label = 'Cancelled';
  }
  if (isPast && status == PaymentStatus.paid) {
    label = 'Completed';
  } else if (isPast && status == PaymentStatus.pending) {
    label = 'Expired';
    bgColor = Colors.grey.shade200;
    textColor = Colors.grey.shade700;
  }
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(30),
    ),
    child: Text(
      label,
      style: AppText.titleMd.copyWith(color: textColor, fontSize: 15),
    ),
  );
}

String bookingCode(String id) {
  final tail = id.length > 6 ? id.substring(id.length - 6) : id;
  return '#SB-${tail.toUpperCase()}';
}
