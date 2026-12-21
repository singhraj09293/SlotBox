import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';
import 'package:slot_box/features/listener/domain/entities/container_listing.dart';

class DetailContainer extends StatelessWidget {
  final ContainerListing container;
  const DetailContainer({super.key, required this.container});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Container Detail', style: AppText.titleLg)),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 10),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.outline.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${container.size} ${container.type}'),
                      Text('₹${container.pricePerM3} per m³'),
                    ],
                  ),
                  Row(
                    children: [
                      Text(container.fromCity, style: AppText.titleLg),
                      Icon(Icons.arrow_forward),
                      Text(container.toPlace, style: AppText.titleLg),
                    ],
                  ),
                  SizedBox(height: 5),
                  Divider(color: AppColors.grey, height: 0.5),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.calendar_month,color: AppColors.secondary,),
                          Column(
                            children: [
                              Text('Departure'),
                              Text(
                                DateFormat(
                                  'dd MMM yyyy',
                                ).format(container.departureDate),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.watch_later_outlined,color: AppColors.secondary,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Est. Transit'),
                              Text('')
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
