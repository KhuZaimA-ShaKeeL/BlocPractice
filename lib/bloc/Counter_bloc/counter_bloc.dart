import 'package:bloc/bloc.dart';

import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState>{
  CounterBloc():super( CounterState()){
    on<IncrementEvent >(_incrementCounter);
    on<DecrementEvent >(_decrementCounter);
  }
  void _incrementCounter(IncrementEvent event,Emitter<CounterState> emit){
    emit(state.copyWith(count: state.count+1));
  }
  void _decrementCounter(DecrementEvent event,Emitter<CounterState> emit){
    emit(state.copyWith(count: state.count-1));
  }
}