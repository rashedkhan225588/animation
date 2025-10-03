import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shimmer/shimmer.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HelloWorld(),
    );
  }
}

class HelloWorld extends StatefulWidget {
  @override
  State<StatefulWidget> createState()=>HelloWorldState();
}


class HelloWorldState extends State<HelloWorld>{
  bool isBig=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter Animation"),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Shimmer.fromColors(
                baseColor: Colors.grey,
                highlightColor: Colors.white,
                child: Container(
                  width: 200,
                  height: 200,
                  color: Colors.white,
                )
            ),
          ],
        ),
      ),
    );
  }
}

