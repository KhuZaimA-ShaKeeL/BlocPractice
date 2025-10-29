part of 'slider_bloc.dart';

 class SliderState extends Equatable{
  double sliderValue;
  SliderState({this.sliderValue=0.0});
  SliderState copyWith({double? sliderValue}){
    return SliderState(
      sliderValue: sliderValue ?? this.sliderValue,
    );
  }
   @override
  List<Object?> get props =>[sliderValue];

 }
