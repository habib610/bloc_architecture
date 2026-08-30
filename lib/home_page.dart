import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  handleClick(){
    setState(() {
      _counter++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(

        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.title),
            Text(
              'You have pushed the button this many times:',
              style: TextStyle(
                fontSize: 18,
                color: Colors.black
              ),
            ),
            OutlinedButton(onPressed: handleClick, child: Text("Increment")),
            Text(
              '$_counter',
            ),
          ]
        )),
    );
  }
}