import 'package:bloc_architecture/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    CounterCubit counterCubit = BlocProvider.of<CounterCubit>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.amber),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.title),
            BlocBuilder<CounterCubit, int>(
              builder: (context, counter) {
                return Text(
                  'You have pushed the button this many times: $counter',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                );
              },
            ),
            OutlinedButton(
              onPressed: () => {counterCubit.increment()},
              child: Text("Increment"),
            ),
          ],
        ),
      ),
    );
  }
}
