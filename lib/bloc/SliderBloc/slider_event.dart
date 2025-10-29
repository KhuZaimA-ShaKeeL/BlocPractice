part of 'slider_bloc.dart';

abstract class SliderEvent extends Equatable {
  @override
  List<Object> get props => [];
}


class SliderChanged extends SliderEvent {
  final double sliderValue;
  SliderChanged({required this.sliderValue});

  @override
  List<Object> get props => [sliderValue];
}
