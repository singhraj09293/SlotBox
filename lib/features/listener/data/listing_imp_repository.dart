import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:slot_box/features/listener/domain/entities/container_listing.dart';
import 'package:slot_box/features/listener/domain/repository/listing_repository.dart';

class ListingImpRepository extends ListingRepository {
  final _firestore = FirebaseFirestore.instance;
  @override
  Future<ContainerListing> createListing(ContainerListing list) async {
    final docRef = _firestore.collection('listing').doc();
    final newListing = list.copyWith(id: docRef.id);
    await docRef.set(newListing.toMap());
    return newListing;
  }

  @override
  Stream<List<ContainerListing>> watchAllListing() {
    return _firestore
        .collection('listing')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((querySnapshot) {
          return querySnapshot.docs.map((doc) {
            return ContainerListing.fromMap(doc.data(), doc.id);
          }).toList();
        });
  }

  @override
  Stream<ContainerListing> watchListing(String id) {
    return _firestore.collection('lising').doc(id).snapshots().map((query) {
      final data = query.data();
      if (data == null) {
        throw Exception('Listing not found');
      }
      return ContainerListing.fromMap(data, query.id);
    });
  }
}
