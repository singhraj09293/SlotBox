import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slot_box/features/auth/presentation/provider/auth_provider.dart';
import 'package:slot_box/features/listener/data/listing_imp_repository.dart';
import 'package:slot_box/features/listener/domain/entities/container_listing.dart';

final listingRepoProvider = Provider<ListingImpRepository>(
  (_) => ListingImpRepository(),
);
final allListingProvider = StreamProvider<List<ContainerListing>>((ref) {
  final repo = ref.watch(listingRepoProvider);
  return repo.watchAllListing();
});
final providerListingProvider = StreamProvider<List<ContainerListing>>((ref) {
  final uid = ref.watch(authStateProvider).value;
  if (uid == null) return Stream.value([]);
  final repo = ref.watch(listingRepoProvider);
  return repo.watchProviderListings(uid);
});

final listingProvider = StreamProvider.autoDispose
    .family<ContainerListing?, String>((ref, id) {
      final repo = ref.watch(listingRepoProvider);
      return repo.watchListing(id);
    });
    
