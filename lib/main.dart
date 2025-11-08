import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String operation = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              width: 300,
              child: TextField(
                readOnly: true,
                decoration: InputDecoration(
                  labelText: operation,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      operation += '1';
                    });
                    
                  },
                  child: Text('1'),
                ),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '2';
                });}, child: Text('2')),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '3';
                });}, child: Text('3')),
                ElevatedButton(onPressed: () {setState(() {
                      operation = '';
                });}, child: Text('C')),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () {setState(() {
                      operation += '4';
                });}, child: Text('4')),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '5';
                });}, child: Text('5')),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '6';
                });}, child: Text('6')),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '*';
                });}, child: Text('X')),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () {setState(() {
                      operation += '7';
                });}, child: Text('7')),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '8';
                });}, child: Text('8')),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '9';
                });}, child: Text('9')),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '/';
                });}, child: Text('/')),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () {setState(() {
                      operation += '+';
                });}, child: Text('+')),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '0';
                });}, child: Text('0')),
                ElevatedButton(onPressed: () {setState(() {
                      operation += '-';
                });}, child: Text('-')),
                ElevatedButton(onPressed: () { 
                 setState(() {
                   ShuntingYardParser p = ShuntingYardParser();
                    Expression exp = p.parse(operation);
                    ContextModel cm=ContextModel();
                    double eval = exp.evaluate(EvaluationType.REAL, cm);
                     
                    operation = eval.toString();
                 });
                }, child: Text('=')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
