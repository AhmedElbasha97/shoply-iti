// lib/features/favorite/presentation/cubit/favorite_state.dart
import '../../data/models/favorite_item.dart';

abstract class FavoriteState {}

class FavoriteInitial extends FavoriteState {}

class FavoriteLoading extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  final List<FavoriteItem> items;
  FavoriteLoaded(this.items);
}

class FavoriteError extends FavoriteState {
  final String message;
  FavoriteError(this.message);
}
