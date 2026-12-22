import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/listener/presentation/provider/listing_provider.dart';

class ContainerBooking extends ConsumerStatefulWidget {
  final String id;
  const ContainerBooking({super.key, required this.id});

  @override
  ConsumerState<ContainerBooking> createState() => _ContainerBookingState();
}

class _ContainerBookingState extends ConsumerState<ContainerBooking> {
  int selectedMeter = 1;
  @override
  Widget build(BuildContext context) {
    final containerAsync = ref.watch(listingProvider(widget.id));
    return containerAsync.when(
      data: (container) {
        if (container == null) {
          return Text('Something went wrong');
        }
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
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.outlineVarient),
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
                              Text(
                                'Max available: ${container.remainingSpace}m³',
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
                          SizedBox(width: 15),
                          Text('$selectedMeter m³', style: AppText.headlineMd),
                          SizedBox(width: 15),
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
