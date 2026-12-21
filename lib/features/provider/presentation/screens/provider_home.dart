import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/core/utilities/error_message.dart';
import 'package:slot_box/features/listener/presentation/provider/listing_provider.dart';
import 'package:slot_box/features/provider/presentation/screens/add_listing.dart';

class ProviderHome extends ConsumerStatefulWidget {
  const ProviderHome({super.key});

  @override
  ConsumerState<ProviderHome> createState() => _ProviderHomeState();
}

class _ProviderHomeState extends ConsumerState<ProviderHome> {
  bool isLoading = false;
  Future<void> deleteList(String id) async {
    setState(() {
      isLoading = true;
    });
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Delete the Listing?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('No'),
          ),
          TextButton(
            onPressed: () async {
              ref.read(listingRepoProvider).deleteList(id);
              Navigator.pop(context);
            },
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }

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
                  padding: const EdgeInsets.symmetric(
                    vertical: 5.0,
                    horizontal: 10,
                  ),
                  child: GestureDetector(
                    onLongPress: () => deleteList(listing.id),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 17,
                      ),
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
                                  style: AppText.titleMd.copyWith(fontSize: 15),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Departs ${DateFormat('dd MMM yyyy').format(listing.departureDate)} • ${listing.size.label} Container",
                          ),
                          SizedBox(height: 10),
                          LinearProgressIndicator(
                            value:
                                (listing.totalSpace - listing.remainingSpace) /
                                listing.totalSpace,
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(99),
                            color: AppColors.secondary,
                            backgroundColor: AppColors.outline.withValues(
                              alpha: 0.3,
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Total: ${listing.totalSpace} m³'),
                              Text(
                                'Booked: ${listing.totalSpace - listing.remainingSpace}m³',
                              ),
                            ],
                          ),
                          SizedBox(height: 7),
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Rate per m³'),
                              Text(
                                listing.pricePerM3.toString(),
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
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: AppColors.secondary,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddListing()),
              );
            },
            label: Text('Add Listing',style: AppText.titleMd.copyWith(color: AppColors.onPrimary),),
            icon: Icon(Icons.add,color: AppColors.onPrimary,),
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
