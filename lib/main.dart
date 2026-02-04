import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white60,
        appBar: AppBar(
          title: Text('Same Photo'),
          backgroundColor: Colors.blue[200],
        ),
        body: ImageApp(),
      ),
    ),
  );
}

class ImageApp extends StatefulWidget {
  @override
  State<ImageApp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ImageApp> {
  @override
  int i = 6;
  int j = 4;
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(
          i == j ? 'Nice' : "try again !!",
          style: TextStyle(fontSize: 40, color: Colors.black),
        ),
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  setState(() {
                    i = Random().nextInt(6) + 1;
                    j = Random().nextInt(6) + 1;
                  });
                },
                child: Image.asset("images/photo-$i.png"),
              ),
            ),
            Expanded(
              child: TextButton(
                onPressed: () {
                  setState(() {
                    i = Random().nextInt(6) + 1;
                    j = Random().nextInt(6) + 1;
                  });
                },
                child: Image.asset('images/photo-$j.png'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
