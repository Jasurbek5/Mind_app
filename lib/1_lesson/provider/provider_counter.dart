import 'package:exa_app/1_lesson/provider/counter_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProviderCounter extends StatelessWidget {
  const ProviderCounter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: Text("Provider Counter"),),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Sen qondaysan?"),
          Text("${context.watch<CounterViewModel>().counter}", style: TextStyle(fontSize: 30),),
          ElevatedButton.icon(onPressed: (){context.read<CounterViewModel>().decrement();}, label: Text("Kamaytirish"), icon: Icon(Icons.remove),)
        ],
      ),
    ),
      floatingActionButton: FloatingActionButton(onPressed: () {context.read<CounterViewModel>().increment();}, child: Icon(Icons.add),),
  );
  }
}