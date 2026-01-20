import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tadapeer/Widget/ayah_widget.dart';
import 'package:tadapeer/Widget/BottomBar.dart';
import 'package:tadapeer/manager/Favoritecubit/favorite_cubit.dart';
import 'package:tadapeer/model/hadith.dart';

class FavoriteHadithGridViewBody extends StatelessWidget {
  const FavoriteHadithGridViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 4,
      child: Stack(
        children: [
          SvgPicture.asset(
            'assets/svg/homebackground.svg',
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          BlocBuilder<FavoriteCubit, FavoriteState>(
            builder: (context, state) {
              return GridView.builder(
                itemCount: context
                    .read<FavoriteCubit>()
                    .favoriteHadithList
                    .Favoritehadiths
                    .length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 300,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (ctx, index) {
                  Hadith item = context
                      .read<FavoriteCubit>()
                      .favoriteHadithList
                      .Favoritehadiths[index];
                  return InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              BottomBar(hadith: item, indexhadith: index),
                        ),
                      );
                    },
                    child: AyahWidget(
                      Hadithkey: item.key,
                      name: item.nameHadith,
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
