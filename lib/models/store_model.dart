import 'package:flutter_bloc/flutter_bloc.dart';

import 'book.dart';

class StoreState {
  const StoreState({this.favoriteIds = const {}, this.cart = const {}});
  final Set<String> favoriteIds;
  final Map<String, int> cart;
  int get cartCount => cart.values.fold(0, (sum, value) => sum + value);
  bool isFavorite(String id) => favoriteIds.contains(id);
  List<Book> get favorites =>
      demoBooks.where((b) => favoriteIds.contains(b.id)).toList();
}

class IkapiStoreModel extends Cubit<StoreState> {
  IkapiStoreModel() : super(const StoreState());
  void toggleFavorite(String id) {
    final next = Set<String>.from(state.favoriteIds);
    next.contains(id) ? next.remove(id) : next.add(id);
    emit(StoreState(favoriteIds: Set.unmodifiable(next), cart: state.cart));
  }

  void addToCart(String id) => emit(
    StoreState(
      favoriteIds: state.favoriteIds,
      cart: Map.unmodifiable({...state.cart, id: (state.cart[id] ?? 0) + 1}),
    ),
  );
  void removeFromCart(String id) {
    final next = Map<String, int>.from(state.cart)..remove(id);
    emit(
      StoreState(favoriteIds: state.favoriteIds, cart: Map.unmodifiable(next)),
    );
  }
}
