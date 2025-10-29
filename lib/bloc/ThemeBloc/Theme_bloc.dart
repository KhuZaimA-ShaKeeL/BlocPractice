import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:untitled3/bloc/ThemeBloc/Theme_State.dart';
import 'package:untitled3/bloc/ThemeBloc/Theme_event.dart';

class ThemeBloc extends Bloc<ThemesEvent,ThemeState>{
  ThemeBloc():super(ThemeState()){
    on<LightTheme>(_onLightTheme);
    on<DarkTheme>(_onDarkTheme);
    on<SystemTheme>(_onSystemTheme);
  }
  _onLightTheme(LightTheme event, Emitter<ThemeState> emit) {
    emit(state.copyWith(themeMode: ThemeMode.light));
  }
  _onDarkTheme(DarkTheme event, Emitter<ThemeState> emit) {
    emit(state.copyWith(themeMode: ThemeMode.dark));
  }
  _onSystemTheme(SystemTheme event, Emitter<ThemeState> emit) {
    emit(state.copyWith(themeMode: ThemeMode.system));
  }


}