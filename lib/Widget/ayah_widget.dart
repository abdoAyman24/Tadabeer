import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tadapeer/core/utils/colorApp.dart';

class AyahWidget extends StatelessWidget {
  const AyahWidget({super.key, required this.Hadithkey, required this.name});
  final String Hadithkey;
  final String name;


  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image.asset('assets/img.png', width: double.infinity),
        SvgPicture.asset('assets/svg/grey.svg', width: double.infinity),
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                Hadithkey,
                style: GoogleFonts.tajawal(
                  fontSize: 12,
                  color: ColorApp.yellow,
                ),
              ),
              Text(
                textAlign: TextAlign.center,
                maxLines: 2,
                textWidthBasis: TextWidthBasis.parent,
                overflow: TextOverflow.ellipsis,
                name,
                style: GoogleFonts.tajawal(
                  wordSpacing: 2,
                  letterSpacing: 2,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: ColorApp.yellow,
                ),
              ),
            ],
          ),
        ),
      ],
    );
    
  }
}
