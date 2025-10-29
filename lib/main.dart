import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/Local%20Notifications/local%20notification%20setup.dart';
import 'package:untitled3/bloc/Counter_bloc/counter_bloc.dart';
import 'package:untitled3/bloc/SliderBloc/slider_bloc.dart';
import 'package:untitled3/bloc/SwitchBloc/switch_bloc.dart';
import 'package:untitled3/bloc/ThemeBlocWithSingleEvent/ThemeBloc.dart';
import 'package:untitled3/bloc/ThemeBlocWithSingleEvent/ThemesState.dart';
import 'package:untitled3/myHome.dart';

import 'Consts/Themes.dart';
import 'bloc/ThemeBloc/Theme_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CounterBloc()),
        BlocProvider(create: (context) => SwitchBloc()),
        BlocProvider(create: (context) => SliderBloc()),
        BlocProvider(create: (context) => ThemeBloc()),
        BlocProvider(create: (context) => ThemesBloc()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    Notifications notifications = Notifications();
    notifications.initNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemesBloc, ThemesState>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          title: 'Flutter Demo',
          theme: Themes.lightTheme,
          darkTheme: Themes.darkTheme,
          themeMode: state.themeMode,
          home: Myhome(),
        );
      },
    );
  }
}
