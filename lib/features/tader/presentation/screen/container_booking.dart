import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';
import 'package:slot_box/features/booking/data/booking_impl_repository.dart';
import 'package:slot_box/features/booking/domain/entities/booking.dart';
import 'package:slot_box/features/booking/presentation/provider/booking_provider.dart';
import 'package:slot_box/features/listener/domain/entities/container_types.dart';
import 'package:slot_box/features/listener/presentation/provider/listing_provider.dart';
import 'package:slot_box/features/tader/presentation/screen/confirm_booking.dart';

class ContainerBooking extends ConsumerStatefulWidget {
  final String id;
  const ContainerBooking({super.key, required this.id});

  @override
  ConsumerState<ContainerBooking> createState() => _ContainerBookingState();
}

class _ContainerBookingState extends ConsumerState<ContainerBooking> {
  int selectedMeter = 1;
  bool isLoading = false;
  Future<void> _book() async {
    print('onpressed called');
    final uid = ref.read(authStateProvider).value;
    final user = ref.read(userProvider).value;
    if (user == null || uid == null) return;
    setState(() {
      isLoading = true;
    });
    try {
      final booking = Booking(
        id: '',
        listingId: widget.id,
        traderId: uid,
        providerName: '',
        fromCity: '',
        toCity: '',
        departureDate: DateTime.now(),
        spaceBooked: selectedMeter.toDouble(),
        pricePerM3: 0,
        amount: 0,
        paymentStatus: PaymentStatus.pending,
        createdAt: null,
        traderName: user.name,
        providerId: '',
        size: ContainerSize.ft20,
        type: ContainerTypes.general,
      );
      final saved = await ref
          .read(bookingRepoProvider)
          .createBooking(booking)
          .timeout(Duration(seconds: 60));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: Duration(seconds: 5),
          backgroundColor: AppColors.primary,
          content: Text(
            'Booking created. Payment pending.',
            style: AppText.titleMd.copyWith(),
          ),
        ),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ConfirmBooking(id: saved.id)),
      );
    } catch (e, st) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(firendlyError(e))));
      debugPrint('STOPPED AT: $lastStep | $e');
      debugPrintStack(stackTrace: st);
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final containerAsync = ref.watch(listingProvider(widget.id));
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
        double price = selectedMeter * container.pricePerM3;
        double fee = price * 0.05;
        double total = price + fee;
        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Selected Space', style: AppText.headlineMd),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Text(container.fromCity, style: AppText.bodyMd),
                    Icon(Icons.arrow_forward),
                    Text(container.toPlace, style: AppText.bodyMd),
                    SizedBox(width: 5),
                    Text(
                      DateFormat('dd MMM').format(container.departureDate),
                      style: AppText.bodyMd,
                    ),
                  ],
                ),
              ],
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: AppColors.outlineVarient,
                      width: 1.5,
                    ),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Space needed (m³)', style: AppText.titleMd),
                              SizedBox(height: 10),
                              Text(
                                'Max available: ${(container.remainingSpace).toInt()}m³',
                                style: AppText.bodyMd,
                              ),
                            ],
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              if (selectedMeter > 0) {
                                setState(() {
                                  selectedMeter -= 1;
                                });
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.surfaceLow,
                                border: Border.all(
                                  color: AppColors.outlineVarient,
                                  width: 1.5,
                                ),
                              ),
                              child: Icon(
                                Icons.remove,
                                size: 20,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text('$selectedMeter m³', style: AppText.headlineMd),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              if (selectedMeter < container.remainingSpace) {
                                setState(() {
                                  selectedMeter += 1;
                                });
                              }
                            },
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.surfaceLow,
                                border: Border.all(
                                  color: AppColors.outlineVarient,
                                  width: 1.5,
                                ),
                              ),
                              child: Icon(
                                Icons.add,
                                size: 20,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Slider(
                        min: 1,
                        max: container.remainingSpace.toDouble(),
                        divisions: container.remainingSpace > 1
                            ? (container.remainingSpace - 1).toInt()
                            : 1,
                        value: selectedMeter.toDouble(),
                        onChanged: (value) {
                          setState(() {
                            selectedMeter = value.round();
                          });
                        },
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('1 m³', style: AppText.bodyMd.copyWith()),
                          Text(
                            '${(container.remainingSpace) ~/ 2} m³',
                            style: AppText.bodyMd.copyWith(),
                          ),
                          Text(
                            '${container.remainingSpace} m³',
                            style: AppText.bodyMd.copyWith(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: AppColors.outlineVarient,
                      width: 1.5,
                    ),
                    color: Colors.white,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Price Summary ',
                        style: AppText.titleLg.copyWith(fontSize: 20),
                      ),
                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Space ($selectedMeter m³ ×  ${NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0).format(container.pricePerM3)})',
                            style: AppText.bodyMd.copyWith(fontSize: 18),
                          ),
                          Text(
                            NumberFormat.currency(
                              locale: 'en_IN',
                              symbol: '₹',
                              decimalDigits: 0,
                            ).format(price),
                            style: AppText.titleLg.copyWith(fontSize: 20),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Platform fee (5%)',
                            style: AppText.bodyMd.copyWith(fontSize: 18),
                          ),
                          Text(
                            NumberFormat.currency(
                              locale: 'en_IN',
                              symbol: '₹',
                              decimalDigits: 0,
                            ).format(fee),
                            style: AppText.titleLg.copyWith(fontSize: 20),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Divider(color: AppColors.outlineVarient, thickness: 1.3),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total payable', style: AppText.headlineMd),
                          Text(
                            NumberFormat.currency(
                              locale: 'en_IN',
                              symbol: '₹',
                              decimalDigits: 0,
                            ).format(total),
                            style: AppText.titleLg.copyWith(fontSize: 20),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    isLoading ? null : _book();
                  },
                  child: isLoading
                      ? CircularProgressIndicator(color: AppColors.onPrimary)
                      : Text(
                          'Reserved Space • ${NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0).format(total)}',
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
