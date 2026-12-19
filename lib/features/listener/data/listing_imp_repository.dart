import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:slot_box/features/listener/domain/entities/container_listing.dart';
import 'package:slot_box/features/listener/domain/repository/listing_repository.dart';

class ListingImpRepository extends ListingRepository {
  final _firestore = FirebaseFirestore.instance;
  final _collection = 'listing';
  @override
  Future<ContainerListing> createListing(ContainerListing list) async {
    final docRef = _firestore.collection(_collection).doc();
    final newListing = list.copyWith(id: docRef.id);
    await docRef.set(newListing.toMap());
    return newListing;
  }

  @override
  Stream<List<ContainerListing>> watchAllListing() {
    return _firestore
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((querySnapshot) {
          return querySnapshot.docs.map((doc) {
            return ContainerListing.fromMap(doc.data(), doc.id);
          }).toList();
        });
  }

  @override
  Stream<ContainerListing?> watchListing(String id) {
    return _firestore.collection(_collection).doc(id).snapshots().map((query) {
      final data = query.data();
      if (data == null) {
        return null;
      }
      return ContainerListing.fromMap(data, query.id);
    });
  }

  @override
  Stream<List<ContainerListing>> watchProviderListings(String providerId) {
    return _firestore
        .collection(_collection)
        .where('providerId', isEqualTo: providerId)
        .snapshots()
        .map((querySnapshot) {
          return querySnapshot.docs.map((doc) {
            return ContainerListing.fromMap(doc.data(), doc.id);
          }).toList();
        });
  }

  Future<void> deleteList(String listingId) async {
     await _firestore.collection(_collection).doc(listingId).delete();
  }
}
