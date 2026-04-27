import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String nome = "";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Minha Primeira Aplicação de boas-vindas'),
          actions: [
            IconButton(
              icon: const Icon(Icons.person),
              onPressed: () {
                print("Ícone do AppBar pressionado");
              },
            )
          ],
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Bem vindo ao mundo flutter',
                style: TextStyle(fontSize: 20),
              ),

              const SizedBox(height: 10),

              const Text(
                'Esse é seu primeiro app Flutter 🚀',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 20),

              Text(
                nome,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              heroTag: "btn1",
              onPressed: () {
                print("botão precionado");
              },
              child: const Icon(Icons.add),
            ),

            const SizedBox(height: 10),

            FloatingActionButton(
              heroTag: "btn2",
              onPressed: () {
                setState(() {
                  nome = "Gustavo";
                });
              },
              child: const Icon(Icons.person),
            ),
          ],
        ),
      ),
    );
  }
}