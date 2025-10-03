import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HelloWorld(),
    );
  }
}

class HelloWorld extends StatelessWidget {
  const HelloWorld({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Flutter Animation"),),
        body: Center(
            child: Text("This is product item")
                .animate()
                .swap(
                duration: 10000.ms,
                builder: (_,_)=> Text("Delete !",style: TextStyle(fontSize: 50),)
            )
        )
    );
  }
}


