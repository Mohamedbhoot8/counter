import 'package:equatable/equatable.dart';

class CounterState extends Equatable {
  final int counter;

  const CounterState(this.counter);

  @override
  List<Object?> get props => [counter];
}

class IncrementCounter extends CounterState {
  const IncrementCounter(super.counter);
}

class DecrementCounter extends CounterState {
  const DecrementCounter(super.counter);
}
