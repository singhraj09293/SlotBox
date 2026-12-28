import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/features/booking/presentation/provider/booking_provider.dart';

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
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                color: AppColors.outlineVarient,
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
                          padding: EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: isCompleted
                                ? AppColors.outlineVarient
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
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: isCompleted
                              ? Colors.white
                              : AppColors.outlineVarient,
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
    return upcomingContainer.when(
      data: () {},
      error: (e, st) {},
      loading: () {},
    );
  }
}

class Completed extends StatelessWidget {
  const Completed({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
