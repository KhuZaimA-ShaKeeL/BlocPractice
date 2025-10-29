import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/bloc/ThemeBlocWithSingleEvent/ThemeBloc.dart';
import '../../bloc/ThemeBlocWithSingleEvent/ThemesEvent.dart';
import '../../bloc/ThemeBlocWithSingleEvent/ThemesState.dart';

class Settingpage extends StatefulWidget {
  const Settingpage({super.key});

  @override
  State<Settingpage> createState() => _SettingpageState();
}

class _SettingpageState extends State<Settingpage> {
  String themeMode = "Light";

  @override
  Widget build(BuildContext context) {
   // ThemeBloc themeBloc = context.read<ThemeBloc>();
    ThemesBloc themeBloc = context.read<ThemesBloc>();
    return Scaffold(
      appBar: AppBar(title: Text("Setting Page"), centerTitle: true),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocBuilder<ThemesBloc, ThemesState>(
            builder: (context, state) {
              return ExpansionTile(
                title: Text("Themes"),

           /*     children: [
                  RadioListTile(
                    value: ThemeMode.light,
                    groupValue: state.themeMode,
                    onChanged: (value) {
                      print("value:$value");
                      themeBloc.add(LightTheme());
                    },
                    title: Text("Light Theme"),
                  ),
                  RadioListTile(
                    value: ThemeMode.dark,
                    groupValue:state.themeMode,
                    onChanged: (value) {
                      print("value:$value");
                      themeBloc.add(DarkTheme());
                    },
                    title: Text("Dark Theme"),
                  ),
                  RadioListTile(
                    value: ThemeMode.system,
                    groupValue: state.themeMode,
                    onChanged: (value) {
                      print("value:$value");
                      themeBloc.add(SystemTheme());
                    },
                    title: Text("System Theme"),
                  ),
                ],*/
                children: [
                  RadioListTile(value: ThemeMode.light,groupValue: state.themeMode,onChanged: (value){
                    themeBloc.add(ToggleThemeEvent(themeMode: "Light"));
                  },title: Text("Light Theme"),activeColor: Theme.of(context).colorScheme.primary,),
                  RadioListTile(value: ThemeMode.dark,groupValue: state.themeMode,onChanged: (value){
                    themeBloc.add(ToggleThemeEvent(themeMode: "Dark"));
                  },title: Text("Dark Theme"),),
                  RadioListTile(value: ThemeMode.system,groupValue: state.themeMode,onChanged: (value){
                    themeBloc.add(ToggleThemeEvent(themeMode: "System"));
                  },title: Text("System Theme"),),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
