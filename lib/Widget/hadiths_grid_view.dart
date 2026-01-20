import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tadapeer/Widget/ayah_widget.dart';
import 'package:tadapeer/Widget/BottomBar.dart';
import 'package:tadapeer/manager/hadith_cubit/hadith_cubit.dart';
import 'package:tadapeer/model/hadith.dart';

class HadithGridViewBody extends StatelessWidget {
  const HadithGridViewBody({super.key});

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
          BlocBuilder<HadithCubit, HadithState>(
            builder: (context, state) {
              if (state is HadithLoadFailure) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Text('Failure', style: TextStyle(fontSize: 50))],
                );
              } else if (state is HadithSuccessLOad) {
                return GridView.builder(
                  itemCount: state.hadiths.length,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 300,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (ctx, index) {
                    Hadith item = state.hadiths[index];
                    return InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => BottomBar(
                                      hadith: item,
                                      indexhadith: index,
                                    ),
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
              }
              return Column(
                children: [Center(child: CircularProgressIndicator())],
              );
            },
          ),
        ],
      ),
    );
  }
}
