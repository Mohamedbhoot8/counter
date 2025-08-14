import 'package:cubitandbloc/cubit/counter_bloc.dart';
import 'package:cubitandbloc/cubit/counter_event.dart';
import 'package:cubitandbloc/cubit/counter_state.dart';
import 'package:cubitandbloc/widget/home_componet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  get state => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ButtonCounter(
                  icon: Icons.add,
                  onPressed: () {
                    context.read<CounterBloc>().add(IncrementEvent());
                  },
                ),
                BlocSelector<CounterBloc, CounterState, int>(
                    selector: (state) => state.counter,
                    builder: (context, counter) {
                      if (state is IncrementCounter) {
                        return Textcounter(
                          counter: counter,
                          color: Colors.green,
                        );
                      } else if (state is DecrementCounter) {
                        return Textcounter(
                          counter: counter,
                          color: Colors.red,
                        );
                      } else {
                        return Textcounter(
                          counter: counter,
                          color: Colors.black,
                        );
                      }
                    }),
                ButtonCounter(
                  icon: Icons.remove,
                  onPressed: () {
                    context.read<CounterBloc>().add(DecrementEvent());
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
