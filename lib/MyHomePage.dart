import 'package:calculator/esewa.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/material.dart';
import 'main.dart';
import 'google_map.dart';
import 'package:math_expressions/math_expressions.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String operation = '';
  final user = FirebaseAuth.instance.currentUser;
  final GoogleSignIn googleSignIn = GoogleSignIn();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 237, 172, 228),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 237, 172, 228),
        title: Text('calculator'),
        centerTitle: true,
        actions: [
          IconButton(
            color: const Color.fromARGB(255, 148, 11, 2),
            onPressed: () {
              googleSignIn.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (Route) => false,
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            Container(
              color: Colors.blueAccent,
              child: Text(
                'Calculator App',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
            ),
            ListTile(
              title: Text('eSewa'),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Esewa()),
                );
              },
            ),
            ListTile(
              title: Text('Google Map'),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GoogleMap()),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              width: 300,
              child: Align(
                alignment: AlignmentGeometry.center,
                child: Text(
                  'Hi 👋 ${user?.displayName ?? 'guest'}  ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            SizedBox(
              width: 300,
              child: TextField(
                textAlign: TextAlign.left,
                readOnly: true,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(20),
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
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 10, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '1';
                        });
                      },
                      child: Text('1'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 10, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '2';
                        });
                      },
                      child: Text('2'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 10, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '3';
                        });
                      },
                      child: Text('3'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 10, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation = '';
                        });
                      },
                      child: Text('C'),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '4';
                        });
                      },
                      child: Text('4'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '5';
                        });
                      },
                      child: Text('5'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '6';
                        });
                      },
                      child: Text('6'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purpleAccent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '*';
                        });
                      },
                      child: Text('X'),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '7';
                        });
                      },
                      child: Text('7'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '8';
                        });
                      },
                      child: Text('8'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '9';
                        });
                      },
                      child: Text('9'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purpleAccent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '/';
                        });
                      },
                      child: Text('/'),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purpleAccent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '+';
                        });
                      },
                      child: Text('+'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '0';
                        });
                      },
                      child: Text('0'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purpleAccent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          operation += '-';
                        });
                      },
                      child: Text('-'),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(0, 0, 5, 20),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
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
                      child: Text('='),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              child: Text(
                user?.email ?? "no-email-found",
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
