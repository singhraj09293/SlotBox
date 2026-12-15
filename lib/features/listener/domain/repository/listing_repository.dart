import 'package:slot_box/features/listener/domain/entities/container_listing.dart';

abstract class ListingRepository {
  Future<ContainerListing> createListing(ContainerListing list);
  Stream<List<ContainerListing>> watchAllListing();
  Stream<ContainerListing?> watchListing(String id);
  Stream<List<ContainerListing>> watchProviderListings(String providerId);
}
