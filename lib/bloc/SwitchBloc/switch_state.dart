part of 'switch_bloc.dart';

class SwitchState extends Equatable{
  bool isSwitchOn;
  SwitchState({this.isSwitchOn=false});

  SwitchState copyWith({bool? isSwitchOn}){
    return SwitchState(
      isSwitchOn: isSwitchOn ?? this.isSwitchOn,
    );
  }
  @override

  List<Object?> get props => [isSwitchOn];

}