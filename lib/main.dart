import 'package:deployslicksale/Screens/Introduction/newintro.dart';
import 'package:flutter/material.dart';
import 'package:deployslicksale/Screens/Introduction/intro.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      
      home: const AnimatedIntroPage(texts: ["Slicksale", 'Sell a ton of stuff', "become a seller"] )
    );
  }
}




