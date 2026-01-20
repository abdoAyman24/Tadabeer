import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tadapeer/Widget/audio_hadith_grid_view_body.dart';

import 'package:tadapeer/core/utils/string.dart';

class AudioHadith extends StatefulWidget {
  @override
  State<AudioHadith> createState() => _AudioHadithState();
}

class _AudioHadithState extends State<AudioHadith> {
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
                          children: [TextApp.screen2],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AudioHadithGridViewBody(),
          ],
        ),
      ),
    );
  }
}







//  FutureBuilder(
//                     future: myDatabase.getAllHadith(),
//                     builder: (ctx, AsyncSnapshot snapshot) {
//                       if (snapshot.hasData) {
//                         return GridView.builder(
//                           itemCount: snapshot.data.length,
//                           gridDelegate:
//                               const SliverGridDelegateWithMaxCrossAxisExtent(
//                                 maxCrossAxisExtent: 300,
//                                 crossAxisSpacing: 10,
//                                 mainAxisSpacing: 10,
//                               ),
//                           itemBuilder: (ctx, index) {
//                             Hadith item = snapshot.data[index];
//                             return InkWell(
//                               onTap: () {
//                                 Navigator.of(context).push(
//                                   MaterialPageRoute(
//                                     builder: (ctx) => LocalHadith(
//                                       hadith: item,
//                                       indexHadith: index,
//                                     ),
//                                   ),
//                                 );
//                               },
//                               child: ayah(item.key, item.nameHadith),
//                             );
//                           },
//                         );
//                       }
//                       return const Center(child: CircularProgressIndicator());
//                     },
//                   ),