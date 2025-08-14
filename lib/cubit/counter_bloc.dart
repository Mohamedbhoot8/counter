import 'package:cubitandbloc/cubit/counter_event.dart';
import 'package:cubitandbloc/cubit/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(0 )) {
    on<IncrementEvent>((event, emit) {
      emit(
          IncrementCounter(state.counter + 1 ));
    });
    on<DecrementEvent>((event, emit) {
      emit(
          DecrementCounter(state.counter - 1));
    });
  
  }
}
