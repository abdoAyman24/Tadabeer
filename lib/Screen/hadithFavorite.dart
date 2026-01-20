import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tadapeer/Widget/favorite_hadith_grid_view.dart';
import 'package:tadapeer/core/utils/string.dart';

class HadithFav extends StatefulWidget {
  const HadithFav({super.key});

  @override
  State<HadithFav> createState() => _HadithFavState();
}

class _HadithFavState extends State<HadithFav> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Stack(
                children: [
                  SvgPicture.asset(
                    'assets/svg/homebackground.svg',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          const Text(''),
                          SvgPicture.asset('assets/svg/logo.svg'),
                          InkWell(
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                            child: SvgPicture.asset(
                              'assets/svg/arrow-right.svg',
                              width: 16,
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [TextApp.screen1],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          FavoriteHadithGridViewBody(),
          ],
        ),
      ),
    );
  }
}
