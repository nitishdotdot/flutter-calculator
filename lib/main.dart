import 'package:flutter/material.dart';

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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Center(child: Column(children: [
        SizedBox(
          width: 300,
          child:  TextField(readOnly: true,decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)))
       ,)
        ),
        Row(
          children: [ 
            ElevatedButton(onPressed: (){}, child: Text('1')),
            ElevatedButton(onPressed: (){}, child: Text('2')),
            ElevatedButton(onPressed: (){}, child: Text('3')),
            ElevatedButton(onPressed: (){}, child: Text('C')),
          ],
        ),
        Row(
          children: [ 
            ElevatedButton(onPressed: (){}, child: Text('4')),
            ElevatedButton(onPressed: (){}, child: Text('5')),
            ElevatedButton(onPressed: (){}, child: Text('6')),
            ElevatedButton(onPressed: (){}, child: Text('X')),
          ],
        ),
         Row(
          children: [ 
            ElevatedButton(onPressed: (){}, child: Text('7')),
            ElevatedButton(onPressed: (){}, child: Text('8')),
            ElevatedButton(onPressed: (){}, child: Text('9')),
            ElevatedButton(onPressed: (){}, child: Text('/')),
          ],
        ),
         Row(
          children: [ 
            ElevatedButton(onPressed: (){}, child: Text('+')),
            ElevatedButton(onPressed: (){}, child: Text('0')),
            ElevatedButton(onPressed: (){}, child: Text('-')),
            ElevatedButton(onPressed: (){}, child: Text('=')),
          ],
        ),
        ])),
    );
  }
}
