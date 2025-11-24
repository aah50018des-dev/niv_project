import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  final String text;

  const Page2({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Page 2")),
      body: Center(
        child: Text(text, style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
