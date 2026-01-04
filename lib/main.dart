import 'package:flutter/material.dart';
import 'package:spicy_dicey/gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Center(
            child: Text(
                style: TextStyle(fontSize: 40.0, fontWeight: FontWeight.bold),
                'Shake it like It\'s hot'),
          ),
        ),
        body: const GradientContainer(
          colors: [
            Color.fromARGB(255, 10, 72, 240),
            Color.fromARGB(255, 11, 12, 3),
            Color.fromARGB(255, 12, 12, 70)
          ],
        ),
      ),
    ),
  );
}
