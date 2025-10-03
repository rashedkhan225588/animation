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
            child: Text("Hello Animation").animate().toggle(
                duration: 10.seconds,
                builder: (_,value,_){
                  return Text(
                    value? "01":"02",
                    style: TextStyle(fontSize: 100),
                  );
                }
            )
        )
    );
  }
}


