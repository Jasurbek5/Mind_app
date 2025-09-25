import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Title"),
        centerTitle: true,
      ),
      body: Container(
        height: 10,
        width: 10,
        decoration: BoxDecoration(
          color: Colors.blue,
          shape: BoxShape.circle,
          gradient: const LinearGradient(colors: [
            Colors.white,
            Colors.orangeAccent,
          ])
        ),
        constraints: const BoxConstraints(
          maxHeight: 100,
          maxWidth: 100,
          minHeight: 50,
          minWidth: 50,
        ),
      ),
    );
  }
}
