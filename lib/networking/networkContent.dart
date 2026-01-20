import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tadapeer/core/utils/colorApp.dart';

class NetworkingPageContent extends StatefulWidget {
  final String data;

  NetworkingPageContent({required this.data});

  @override
  _NetworkingPageContentState createState() => _NetworkingPageContentState();
}

class _NetworkingPageContentState extends State<NetworkingPageContent> {
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Column(
            children: [
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(""),
                  SvgPicture.asset("assets/svg/logo.svg"),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: SvgPicture.asset('assets/svg/arrow-right.svg'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _convertHadith(context, widget.data),
                    // Text(widget.data)
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

RichText _convertHadith(BuildContext context, String text) {
  text = text.replaceAll('(', '{');
  text = text.replaceAll(')', '}');

  List<String> split = text.split(RegExp("{"));

  List<String> hadiths = split.getRange(1, split.length).fold([], (t, e) {
    var texts = e.split("}");

    if (texts.length > 1) {
      return List.from(
        t,
      )..addAll(["{${texts.first}}", "${e.substring(texts.first.length + 1)}"]);
    }
    return List.from(t)..add("{${texts.first}");
  });

  return RichText(
    textAlign: TextAlign.right,
    text: TextSpan(
      style: GoogleFonts.tajawal(color: ColorApp.Dark),
      children: [TextSpan(text: split.first)]
        ..addAll(
          hadiths
              .map(
                (text) => text.contains("{")
                    ? TextSpan(
                        text: text,
                        style: GoogleFonts.tajawal(
                          color: ColorApp.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : TextSpan(text: text),
              )
              .toList(),
        ),
    ),
    textDirection: TextDirection.rtl,
  );
}
