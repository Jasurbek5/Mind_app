import 'package:flutter/material.dart';

class Column1 extends StatelessWidget {
  const Column1({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Exa App", style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black,),

          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                ),
              ),
              Container(
                height: 100,
                width: 100,
                decoration: const BoxDecoration(
                  color: Colors.yellow,
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                height: 100,
                width: 100,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(onPressed: () { }, child: const Icon(Icons.add),),
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              height: 90,
              width: double.infinity,
              color: Colors.blueAccent,
              child: Text("Drawer", style: TextStyle(fontSize: 20), ),

            ),
          ]
        ),

      ),
    );



  }
}