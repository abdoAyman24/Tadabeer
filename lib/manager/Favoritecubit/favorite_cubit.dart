import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tadapeer/core/function/hadith_list.dart';
import 'package:tadapeer/model/hadith.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit(this.favoriteHadithList) : super(FavoriteInitial());
  final HadithList favoriteHadithList;

  void addToFavorite(Hadith hadith) {
    favoriteHadithList.addToFavorite(hadith);
    emit(AddToFavorite());
    emit(Success());
  }

  void deleteFromFavorite(Hadith hadith) {
    favoriteHadithList.removeFromeFavorite(hadith);
    emit(DeleteFromFavorite());
    emit(Success());
  }
}
