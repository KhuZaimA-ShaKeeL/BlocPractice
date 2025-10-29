import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'switch_event.dart';
part 'switch_state.dart';

class SwitchBloc extends Bloc<SwitchEvent, SwitchState> {
  SwitchBloc() :super( SwitchState()) {
    on<SwitchOnAndOffEvent>(_enableOrDesableNotification);
  }
  _enableOrDesableNotification(SwitchOnAndOffEvent event ,Emitter<SwitchState>emit){
    emit(state.copyWith(isSwitchOn: !state.isSwitchOn));
  }
}
