import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/favorite_repository.dart';
import '../../data/models/favorite_item.dart';
import 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final FavoriteRepository _repo;
  StreamSubscription<List<FavoriteItem>>? _sub;

  FavoriteCubit(this._repo) : super(FavoriteInitial()) {
    _start();
  }

  void _start() {
    emit(FavoriteLoading());
    _sub?.cancel();
    _sub = _repo.watchFavorites().listen((items) {
      emit(FavoriteLoaded(items));
    }, onError: (e) => emit(FavoriteError(e.toString())));
  }

  Future<void> addFavorite(FavoriteItem item) async {
    try {
      await _repo.addFavorite(item);
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> removeFavorite(int productId) async {
    try {
      await _repo.removeFavorite(productId);
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  /// ✅ Toggle favorite (add or remove)
  Future<void> toggleFavorite(FavoriteItem item) async {
    final currentState = state;
    if (currentState is FavoriteLoaded) {
      final exists = currentState.items.any((f) => f.productId == item.productId);
      if (exists) {
        await removeFavorite(item.productId);
      } else {
        await addFavorite(item);
      }
    } else {
      await addFavorite(item);
    }
  }
  /// Check if an item is already in favorites
  bool isFavorite(int productId) {
    if (state is FavoriteLoaded) {
      final items = (state as FavoriteLoaded).items;
      return items.any((item) => item.productId == productId);
    }
    return false;
  }
  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
