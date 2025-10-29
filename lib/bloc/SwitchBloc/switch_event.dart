part of 'switch_bloc.dart';


abstract class SwitchEvent extends Equatable {
  SwitchEvent();
  @override
  List<Object> get props =>[];
}
class SwitchOnAndOffEvent extends SwitchEvent {}

