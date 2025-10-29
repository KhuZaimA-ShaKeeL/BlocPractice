import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/bloc/SliderBloc/slider_bloc.dart';

import '../../bloc/SwitchBloc/switch_bloc.dart';

class SwitchExample extends StatelessWidget {
  const SwitchExample({super.key});

  @override
  Widget build(BuildContext context) {
    final switchBloc = context.read<SwitchBloc>();
    return Scaffold(
      appBar: AppBar(title: Text("Switch Example"), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          BlocBuilder<SwitchBloc, SwitchState>(
            builder: (context, state) {
              return SwitchListTile(
                value: state.isSwitchOn,
                activeColor: Theme.of(context).colorScheme.onSecondary,
                onChanged: (value) {
                  switchBloc.add(SwitchOnAndOffEvent());
                },
                title: Text("Notifications"),
              );
            },
          ),
          SizedBox(height: 20),
          BlocBuilder<SliderBloc, SliderState>(
            builder: (context, state) {
              return Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 200,
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    color: Colors.red.withOpacity(state.sliderValue),
                  ),
                  SizedBox(height: 20),
                  Slider(
                    value: state.sliderValue,
                    onChanged: (value) {
                      print("changed Value:$value");

                      context.read<SliderBloc>().add(
                        SliderChanged(sliderValue: value),
                      );
                      print("State Value:${state.sliderValue}");
                    },
                    min: 0,
                    max: 1,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
