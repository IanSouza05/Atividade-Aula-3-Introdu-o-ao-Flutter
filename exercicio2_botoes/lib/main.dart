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
        alignment: Alignment(-0.3, -0.7), // Posicionamento do quadrado na tela
        child: Container(
          margin: const EdgeInsets.all(10.0),
          color: Colors.red,
          width: 125.0,
          height: 125.0,
          alignment: Alignment.topLeft, // Mantém o conteúdo no topo esquerdo padding: const EdgeInsets.all(10.0),
          padding: const EdgeInsets.all(10.0),// Adiciona um respiro para não colar na borda
          child: const Row(
            children: [
              Text(
                "Hi Mom",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(width: 2),
              Icon(Icons.egg, color: Colors.yellow)
            ],
          ),
        ),
      ),

      // barra de botoes
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero, // ajusta os pixels
        color: Colors.blue,
        child: SizedBox(
          height: 80.0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // botão 1
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.call, color: Colors.white),
                    onPressed: () => print("Call clicada"),
                  ),
                  Text(
                    "Call",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              // Botão 2
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.telegram, color: Colors.white),
                    onPressed: () => print("Route  clicada"),
                  ),
                  Text(
                    "Route",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              // Botão 3
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: () => print("Share clicada"),
                  ),
                  Text(
                    "Share",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
