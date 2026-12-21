import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/listener/presentation/provider/listing_provider.dart';
import 'package:slot_box/features/tader/presentation/screen/detail_container.dart';

class TraderHome extends ConsumerStatefulWidget {
  const TraderHome({super.key});

  @override
  ConsumerState<TraderHome> createState() => _TraderHomeState();
}

class _TraderHomeState extends ConsumerState<TraderHome> {
  @override
  Widget build(BuildContext context) {
    final trader = ref.watch(allListingProvider);
    return trader.when(
      data: (list) {
        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Namaste!',
                  style: AppText.headlineMd.copyWith(
                    color: AppColors.onSecondaryContainer,
                  ),
                ),
                Text('Book Container Space', style: AppText.titleLg),
              ],
            ),
          ),
          body: Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                final listing = list[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 5.0,
                    horizontal: 10,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailContainer(container: listing),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 17,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.onPrimary,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: AppColors.outline,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(listing.fromCity, style: AppText.titleLg),
                              Icon(Icons.arrow_forward),
                              Text(listing.toPlace, style: AppText.titleLg),
                              Spacer(),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 5,
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.secondaryContainer,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '${listing.remainingSpace}m³ left',
                                  style: AppText.titleMd.copyWith(
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Text(
                            "${DateFormat('dd MMM yyyy').format(listing.departureDate)} • ${listing.size.label} Container",
                          ),
                          SizedBox(height: 10),
                          LinearProgressIndicator(
                            value:
                                (listing.totalSpace -
                                    listing.remainingSpace) /
                                listing.totalSpace,
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(99),
                            color: AppColors.secondary,
                            backgroundColor: AppColors.outline.withValues(
                              alpha: 0.3,
                            ),
                          ),
                          SizedBox(height: 15),
          
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                listing.providerName,
                                style: AppText.bodyMd,
                              ),
                              Text(
                                '₹${listing.pricePerM3}/m³',
                                style: AppText.titleLg,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: ((context, index) => SizedBox(height: 2)),
              itemCount: list.length,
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
