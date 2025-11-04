import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lashin/Cart/state/cart_state.dart';

class ShoppingCubit extends Cubit<ShoppingState> {
  ShoppingCubit() : super(ShoppingInitial());

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _userId => _auth.currentUser?.uid ?? '';

  Future<void> addToShoppingCart({
    required String id,
    required String title,
    required String category,
    required String description,
    required double price,
    required String image,
    required double rating,
  }) async {
    if (_userId.isEmpty) {
      emit(ShoppingError("User not authenticated"));
      return;
    }

    emit(ShoppingLoading());

    try {
      DocumentReference docRef = _firestore
          .collection('users')
          .doc(_userId)
          .collection('shoppingCart')
          .doc(id);

      DocumentSnapshot doc = await docRef.get();

      if (doc.exists) {
        await docRef.update({
          'quantity': (doc['quantity'] as int) + 1,
          'price': ((doc['price'] as double) +
              ((doc['price'] as double) / (doc['quantity'] as int))),
        });
      } else {
        await docRef.set({
          'title': title,
          'price': price,
          'image': image,
          'category': category,
          'description': description,
          'rating': rating,
          'quantity': 1,
        });
      }

      emit(ShoppingSuccess());
    } catch (e) {
      emit(ShoppingError(e.toString()));
    }
  }

  Future<void> remove(String id) async {
    if (_userId.isEmpty) return;

    try {
      DocumentReference docRef = _firestore
          .collection('users')
          .doc(_userId)
          .collection('shoppingCart')
          .doc(id);

      DocumentSnapshot doc = await docRef.get();

      if (doc.exists && (doc['quantity'] as int) > 1) {
        await docRef.update({
          'quantity': (doc['quantity'] as int) - 1,
          'price': ((doc['price'] as double) -
              ((doc['price'] as double) / (doc['quantity'] as int)))
        });
      } else {
        await removeFromShoppingCart(id);
      }

      emit(ShoppingSuccess());
    } catch (e) {
      emit(ShoppingError(e.toString()));
    }
  }

  Future<void> removeFromShoppingCart(String id) async {
    if (_userId.isEmpty) return;

    try {
      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('shoppingCart')
          .doc(id)
          .delete();

      emit(ShoppingSuccess());
    } catch (e) {
      emit(ShoppingError(e.toString()));
    }
  }

  Stream<QuerySnapshot> fetchShoppingCart() {
    if (_userId.isEmpty) return const Stream.empty();

    return _firestore
        .collection('users')
        .doc(_userId)
        .collection('shoppingCart')
        .snapshots();
  }

  Future<void> addToFavorites({
    required String id,
    required String title,
    required String category,
    required String description,
    required double price,
    required String image,
    required double rating,
  }) async {
    if (_userId.isEmpty) {
      emit(ShoppingError("User not authenticated"));
      return;
    }

    try {
      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('favorites')
          .doc(id)
          .set({
        'title': title,
        'price': price,
        'image': image,
        'category': category,
        'description': description,
        'rating': rating,
        'quantity': 1,
      });

      emit(ShoppingSuccess());
    } catch (e) {
      emit(ShoppingError(e.toString()));
    }
  }

  Future<void> removeFromFavorites(String id) async {
    if (_userId.isEmpty) return;

    try {
      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('favorites')
          .doc(id)
          .delete();

      emit(ShoppingSuccess());
    } catch (e) {
      emit(ShoppingError(e.toString()));
    }
  }

  Stream<QuerySnapshot> fetchFavorites() {
    if (_userId.isEmpty) return const Stream.empty();

    return _firestore
        .collection('users')
        .doc(_userId)
        .collection('favorites')
        .snapshots();
  }

  Future<double> fetchTotalPrice() async {
    if (_userId.isEmpty) return 0.0;

    double totalPrice = 0.0;
    QuerySnapshot cartSnapshot = await _firestore
        .collection('users')
        .doc(_userId)
        .collection('shoppingCart')
        .get();

    for (var doc in cartSnapshot.docs) {
      totalPrice += (doc['price'] as num).toDouble();
    }

    return totalPrice;
  }

  Future<double> getTotalPrice() async {
    return await fetchTotalPrice();
  }

  Future<int> fetchTotalItems() async {
    if (_userId.isEmpty) return 0;

    int totalItems = 0;
    QuerySnapshot cartSnapshot = await _firestore
        .collection('users')
        .doc(_userId)
        .collection('shoppingCart')
        .get();

    for (var doc in cartSnapshot.docs) {
      totalItems += (doc['quantity'] as num).toInt();
    }

    return totalItems;
  }

  Future<int> getTotalItems() async {
    return await fetchTotalItems();
  }

  Future<void> clearShoppingCart() async {
    if (_userId.isEmpty) return;

    try {
      QuerySnapshot cartSnapshot = await _firestore
          .collection('users')
          .doc(_userId)
          .collection('shoppingCart')
          .get();

      for (var doc in cartSnapshot.docs) {
        await doc.reference.delete();
      }

      emit(ShoppingSuccess());
    } catch (e) {
      emit(ShoppingError(e.toString()));
    }
  }
}
