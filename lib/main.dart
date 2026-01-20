import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tadapeer/Screen/splashScreen.dart';
import 'package:tadapeer/core/function/hadith_list.dart';
import 'package:tadapeer/core/servece/service_locator.dart';
import 'package:tadapeer/manager/Favoritecubit/favorite_cubit.dart';
import 'package:tadapeer/manager/hadith_cubit/hadith_cubit.dart';

void main() {
  setupGetIt();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FavoriteCubit(getIt.get<HadithList>()),
        ),
        BlocProvider(create: (context) => HadithCubit(getIt.get<HadithList>())),
      ],
      child: MaterialApp(
        title: 'azkar',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
      ),
    );
  }
}
