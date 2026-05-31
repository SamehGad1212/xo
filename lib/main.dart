import 'package:flutter/material.dart';
import 'package:xo/xo/xo_game.dart';
import 'package:xo/xo/xo_main_screeen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: XoGame.routeName,
      routes: {//  بتديني  context وترجع  widget
        "XoMainScreen": (context) => const XoMainScreen(),
        "XoGame": (context) => XoGame(),
      },
    );
  }
}
