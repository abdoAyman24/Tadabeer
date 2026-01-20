import 'package:flutter/material.dart';
import 'package:tadapeer/model/hadith.dart';
import 'package:tadapeer/networking/networkContent.dart';

class NetworkPage extends StatelessWidget {
  final String data;
  final Hadith hadith;

  NetworkPage({required this.data, required this.hadith});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: CustomScrollView(
          slivers: <Widget>[NetworkingPageContent(data: data)],
        ),
      ),
    );
  }
}
