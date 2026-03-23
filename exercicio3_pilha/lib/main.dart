import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter is Fun!"),
        backgroundColor: Colors.green,
      ),

      body: Align(
        alignment: Alignment(-0.3, -0.7),
        child: Container(
          width: 300,
          height: 300,
          child: Stack(
            children: [
              // Quadranho green
              Positioned(
                top: 0,
                left: 0,
                child: Container(
                  color: Colors.green,
                  width: 170,
                  height: 170,
                  child: const Text("Green", style: TextStyle(color: Colors.white),),
                ),
              ),

              // Quadrado red
              Positioned(
                top: 20,
                left: 20,
                child: Container(
                  color: Colors.red,
                  width: 170,
                  height: 170,
                  child: const Text("Red", style: TextStyle(color: Colors.white),),
                ),
              ),

              // Quadrado purple
              Positioned(
                top: 40,
                left: 40,
                child: Container(
                  color: Colors.purpleAccent,
                  width: 170,
                  height: 170,
                  child: const Text("Purple", style: TextStyle(color: Colors.white),),
                ),
              ),
            ],
          ),
       ),
      ),
    );
  }
}
