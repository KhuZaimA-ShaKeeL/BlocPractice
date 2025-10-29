import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/bloc/Counter_bloc/counter_bloc.dart';
import 'package:untitled3/bloc/Counter_bloc/counter_state.dart';

import '../../bloc/Counter_bloc/counter_event.dart';
class Counterpage extends StatefulWidget {
  const Counterpage({super.key});

  @override
  State<Counterpage> createState() => _CounterpageState();
}

class _CounterpageState extends State<Counterpage> {
  //int count =0;

  @override
  Widget build(BuildContext context) {
  final countBloc=context.read<CounterBloc>();
    return Scaffold(
      appBar:AppBar(
        title: Text("Counter Page"),
        centerTitle: true,
      ) ,

      body : Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          BlocBuilder<CounterBloc,CounterState>
            (builder: (context, state) {
            return   Text("Counter Page: ${state.count}");
          },),


          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: (){
               countBloc.add(IncrementEvent());
              }, child: Text("Increment")),
              ElevatedButton(onPressed: (){
                countBloc.add(DecrementEvent());
              }, child: Text("Decrement")),
            ],
          )
        ],
      )

    );
  }
}
