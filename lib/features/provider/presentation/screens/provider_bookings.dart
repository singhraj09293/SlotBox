import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/booking/presentation/provider/booking_provider.dart';
import 'package:slot_box/features/chats/presentation/screen/chat_screen.dart';
import 'package:slot_box/features/tader/presentation/screen/trader_my_booking.dart';

class ProviderBookings extends ConsumerStatefulWidget {
  const ProviderBookings({super.key});

  @override
  ConsumerState<ProviderBookings> createState() => _ProviderBookingsState();
}

class _ProviderBookingsState extends ConsumerState<ProviderBookings> {
  @override
  Widget build(BuildContext context) {
    final providerBooking = ref.watch(providerBookingProvider);
    return providerBooking.when(
      data: (bookin) {
        if (bookin.isEmpty) {
          return Scaffold(
            appBar: AppBar(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bookings', style: AppText.headlineLg),
                  Text(
                    'Tap any booking to chat with the exporter',
                    style: AppText.bodyMd,
                  ),
                ],
              ),
            ),
            body: Center(
              child: Text('No Booking yet!', style: AppText.labelLg),
            ),
          );
        }
        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bookings', style: AppText.headlineMd),
                Text(
                  'Tap any booking to chat with the exporter',
                  style: AppText.bodyMd,
                ),
              ],
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
            child: ListView.separated(
              itemBuilder: (context, index) {
                final pro = bookin[index];
                return Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.outlineVarient,
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(pro.traderName, style: AppText.titleLg),
                          statusBadge(pro.paymentStatus),
                        ],
                      ),
                      Text(
                        '${pro.fromCity} → ${pro.toCity} • ${DateFormat('dd MMM').format(pro.departureDate)}',
                        style: AppText.bodyMd,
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
                            '${pro.spaceBooked} m³ booked',
                            style: AppText.bodyMd,
                          ),
                          SizedBox(width: 10),
                          Text(
                            NumberFormat.currency(
                              locale: 'en_IN',
                              symbol: '₹',
                              decimalDigits: 0,
                            ).format(pro.amount),
                            style: AppText.titleLg.copyWith(fontSize: 20),
                          ),
                          Spacer(),
                          Icon(
                            Icons.message,
                            color: AppColors.secondary,
                            size: 18,
                          ),
                          SizedBox(width: 5),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ChatScreen(
                                  id: pro.id,
                                  name: pro.traderName,
                                ),
                              ),
                            ),
                            child: Text(
                              'Chat',
                              style: AppText.titleMd.copyWith(
                                color: AppColors.secondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: ((context, index) => SizedBox(height: 10)),
              itemCount: bookin.length,
            ),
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
    );
  }
}
