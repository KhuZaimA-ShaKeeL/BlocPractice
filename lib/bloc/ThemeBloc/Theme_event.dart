import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
abstract class ThemesEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class LightTheme extends ThemesEvent {}
class DarkTheme extends ThemesEvent {}
class SystemTheme extends ThemesEvent {}