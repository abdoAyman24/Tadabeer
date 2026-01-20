part of 'favorite_cubit.dart';

sealed class FavoriteState extends Equatable {
  const FavoriteState();

  @override
  List<Object> get props => [];
}

final class FavoriteInitial extends FavoriteState {}
final class AddToFavorite extends FavoriteState {}
final class DeleteFromFavorite extends FavoriteState {}
final class Success extends FavoriteState {}


