import 'package:get_it/get_it.dart';
import 'package:tadapeer/core/function/hadith_list.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  getIt.registerSingleton<HadithList>(HadithList());
}
