import 'package:calculator/glass-button.dart';
import 'package:calculator/glass-card.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'main.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:calculator/auth.dart';
import 'package:calculator/glass-button.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String operation = '';
  final name = FirebaseAuth.instance.currentUser!.displayName;
  final email = FirebaseAuth.instance.currentUser!.email;

  Widget build(BuildContext context) {
    final auth = SignInWithGoogleImplementation();
    final user = auth.user!;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 237, 172, 228),
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('calculator'),
        centerTitle: true,
        actions: [
          IconButton(
            color: const Color.fromARGB(255, 148, 11, 2),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) {
                  return Center(
                    child: GlassCard(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Are You Sure?'),
                          GlassCard(
                            color: Colors.red,
                            child: GestureDetector(
                              onTap: () async {
                                final x = SignInWithGoogleImplementation();
                                await x.signOut();
                                if (!context.mounted) {
                                  return;
                                }
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginPage(),
                                  ),
                                );
                              },
                              child: Text('OK'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white.withAlpha(30),
        shadowColor: Colors.black.withAlpha(30),
        shape: Border.all(color: Colors.white.withAlpha(60), width: 1.5),
        child: ListView(
          children: [
            GlassCard(
              color: Colors.blue,
              child: Text(
                'Calculator App',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
            ),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GlassCard(
                    child: Column(
                      children: [
                        Image.network(user.photoURL.toString()),
                        Text(user.displayName.toString()),
                      ],
                    ),
                  ),
                ],
              ),

              GlassCard(
                color: Colors.green,
                child: TextField(
                  textAlign: TextAlign.left,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelStyle: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                    ),
                    contentPadding: EdgeInsets.all(20),
                    labelText: operation,
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '1';
                        });
                      },
                      child: Text(
                        '1',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '2';
                        });
                      },
                      child: Text(
                        '2',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '3';
                        });
                      },
                      child: Text(
                        '3',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),

                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.red,
                      onPressed: () {
                        setState(() {
                          operation = '';
                        });
                      },
                      child: Text(
                        'C',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '4';
                        });
                      },
                      child: Text(
                        '4',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '5';
                        });
                      },
                      child: Text(
                        '5',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '6';
                        });
                      },
                      child: Text(
                        '6',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.yellow,
                      onPressed: () {
                        setState(() {
                          operation += '*';
                        });
                      },
                      child: Text(
                        'X',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '7';
                        });
                      },
                      child: Text(
                        '7',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '8';
                        });
                      },
                      child: Text(
                        '8',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '9';
                        });
                      },
                      child: Text(
                        '9',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.yellow,
                      onPressed: () {
                        setState(() {
                          operation += '/';
                        });
                      },
                      child: Text(
                        '/',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.yellow,
                      onPressed: () {
                        setState(() {
                          operation += '+';
                        });
                      },
                      child: Text(
                        '+',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(height: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.green,
                      onPressed: () {
                        setState(() {
                          operation += '0';
                        });
                      },
                      child: Text(
                        '0',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(height: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.yellow,
                      onPressed: () {
                        setState(() {
                          operation += '-';
                        });
                      },
                      child: Text(
                        '-',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(height: 10),
                  Expanded(
                    flex: 1,
                    child: GlassButton(
                      color: Colors.yellow,
                      onPressed: () {
                        setState(() {
                          ShuntingYardParser p = ShuntingYardParser();
                          Expression exp = p.parse(operation);
                          ContextModel cm = ContextModel();
                          double eval = exp.evaluate(EvaluationType.REAL, cm);
                          int eval1 = eval.toInt();
                          operation = eval1.toString();
                        });
                      },
                      child: Text(
                        '=',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
