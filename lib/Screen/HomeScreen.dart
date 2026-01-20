import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tadapeer/Screen/HadithScreen.dart';
import 'package:tadapeer/Screen/audioHadith.dart';
import 'package:tadapeer/Screen/hadithFavorite.dart';
import 'package:tadapeer/core/utils/colorApp.dart';
import 'package:tadapeer/core/utils/string.dart';
import 'package:tadapeer/manager/hadith_cubit/hadith_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    context.read<HadithCubit>().getHadiths();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 20.0),
        child: Stack(
          children: [
            SvgPicture.asset(
              'assets/svg/homebackground.svg',
              width: double.infinity,
              height: double.infinity,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 20),
                  Center(child: SvgPicture.asset('assets/svg/logo.svg')),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [TextApp.primarySmalle, TextApp.headerScreen],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: ((context) => HadithScreen()),
                            ),
                          );
                        },
                        child: myCard(
                          ColorApp.primary,
                          ColorApp.primaryDark,
                          TextApp.cardOne,
                          "assets/svg/one.svg",
                          "assets/quran.png",
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: ((context) => AudioHadith()),
                            ),
                          );
                        },
                        child: myCard(
                          ColorApp.red2,
                          ColorApp.yellow,
                          TextApp.cardTwo,
                          "assets/svg/twoo.svg",
                          "assets/play.png",
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (conyext) => HadithFav()),
                          );
                        },
                        child: myCard(
                          ColorApp.red1,
                          ColorApp.red2,
                          TextApp.cardOne,
                          "assets/svg/three.svg",
                          "assets/save-instagram.png",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget myCard(
  Color color1,
  Color color2,
  Text text,
  String path1,
  String path2,
) {
  return Padding(
    padding: const EdgeInsets.only(top: 48, left: 20, right: 20),
    child: Container(
      height: 120,
      decoration: BoxDecoration(
        boxShadow: const [
          BoxShadow(
            offset: Offset(10, 10),
            color: ColorApp.Dark,
            blurRadius: 43,
          ),
        ],
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          colors: [color1, color2],
          begin: AlignmentDirectional.topEnd,
          end: AlignmentDirectional.bottomStart,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Image.asset(path2), text, SvgPicture.asset(path1)],
      ),
    ),
  );
}
