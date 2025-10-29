import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ThemesEvent.dart';
import 'ThemesState.dart';

class ThemesBloc extends Bloc<ThemeEvent, ThemesState> {
  ThemesBloc() : super(ThemesState()) {
    on<ToggleThemeEvent>(_toggleTheme);
    _loadThemeFromPrefs();
  }

  void _toggleTheme(ToggleThemeEvent event, Emitter<ThemesState> emit)async {
    final newThemeMode = await _getThemeMode(event);
    emit(state.copyWith(themeMode: newThemeMode));
  }

  Future<ThemeMode> _getThemeMode(ToggleThemeEvent event) async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    switch (event.themeMode) {
      case "Light":
        prefs.setString("themeMode", "Light");
        return ThemeMode.light;
      case "Dark":
        prefs.setString("themeMode", "Dark");
        return ThemeMode.dark;
      case "System":
        prefs.setString("themeMode", "System");
        return ThemeMode.system;
      default:
        prefs.setString("themeMode", "System");
        return ThemeMode.system;
    }
  }

  Future<void> _loadThemeFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString("themeMode") ?? "System";
    final themeMode = _getThemeModeFromString(saved);
    emit(ThemesState(themeMode: themeMode));
  }

  ThemeMode _getThemeModeFromString(String mode) {
    switch (mode) {
      case "Light":
        return ThemeMode.light;
      case "Dark":
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}
