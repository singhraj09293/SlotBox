import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/listener/presentation/provider/listing_provider.dart';
import 'package:slot_box/features/listener/presentation/screens/add_listing.dart';

class ProviderHome extends ConsumerStatefulWidget {
  const ProviderHome({super.key});

  @override
  ConsumerState<ProviderHome> createState() => _ProviderHomeState();
}

class _ProviderHomeState extends ConsumerState<ProviderHome> {
  @override
  Widget build(BuildContext context) {
    final listingProvider = ref.watch(providerListingProvider);
    return listingProvider.when(
      data: (list) {
        return Scaffold(
          appBar: AppBar(
            title: Text('My Listing', style: AppText.headlineMd),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryContainer.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.verified,
                        color: AppColors.onSecondaryContainer,
                      ),
                      Text(
                        'Approved',
                        style: AppText.labelLg.copyWith(
                          color: AppColors.onSecondaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          body: Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                final listing = list[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                    decoration: BoxDecoration(
                      color: AppColors.onPrimary,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: AppColors.outline, width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(listing.fromCity, style: AppText.titleLg),
                            Icon(Icons.arrow_forward),
                            Text(listing.toPlace, style: AppText.titleLg),
                            SizedBox(width: 8),
                            Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: AppColors.secondaryContainer,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text('${listing.remainingSpace}m³ left'),
                            ),
                          ],
                        ),
                        Text(
                          "Departs ${DateFormat('dd/MM/yyyy').format(listing.departureDate)} • ${listing.size}ft Container",
                        ),
                        LinearProgressIndicator(
                          value:
                              (listing.totalSpace - listing.remainingSpace) /
                              listing.totalSpace,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(99),
                          color: AppColors.secondary,
                          backgroundColor: AppColors.secondaryContainer,
                        ),

                        Row(
                          children: [
                            Text('Total: ${listing.totalSpace} m³'),
                            Text(
                              'Booked: ${listing.totalSpace - listing.remainingSpace}m³',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: ((context, index) => SizedBox(height: 12)),
              itemCount: list.length,
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: AppColors.secondary,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddListing()),
              );
            },
            label: Text('Add Listing'),
            icon: Icon(Icons.add),
          ),
        );
      },
      error: ((error, stackTrace) {
        return Scaffold(body: Center(child: Text(firendlyError(error))));
      }),
      loading: () => Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      ),
    );
  }
}
