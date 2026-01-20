import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tadapeer/core/function/hadith_list.dart';
import 'package:tadapeer/model/hadith.dart';

part 'hadith_state.dart';

class HadithCubit extends Cubit<HadithState> {
  HadithCubit(this.hadithList) : super(HadithInitial());
  final HadithList hadithList;

  void getHadiths() async {
    emit(HadithLoad());
    try {
      var hadiths = await hadithList.getAllHadith();
      emit(HadithSuccessLOad(hadiths: hadiths));
    } catch (e) {
      emit(HadithLoadFailure(errorMessage: e.toString()));
    }
  }
}
