import 'package:calculator/glass-button.dart';
import 'package:calculator/glass-card.dart';
import 'package:flutter/material.dart';
import 'main.dart';
import 'package:calculator/auth.dart';
import 'package:math_expressions/math_expressions.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String operation = '0';
  @override
  Widget build(BuildContext context) {
    final auth = Auth();
    final String? name = auth.name;
    final String? picUrl = auth.picUrl;
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 237, 172, 228),
      appBar: AppBar(
        backgroundColor: Colors.white.withAlpha(30),
        shadowColor: Colors.black.withAlpha(30),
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
                      color: Colors.blue,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Are You Sure?'),
                          SizedBox(
                            width: 90,
                            height: 90,
                            child: GlassButton(
                              color: Colors.red,
                              onPressed: () async {
                                final x = Auth();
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
                              child: Text(
                                'ya',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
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
        height: height,
        width: width,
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
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                flex: 2,
                child: Align(
                  alignment: AlignmentGeometry.center,
                  child: GlassCard(
                    radius: 70,
                    child: Column(
                      children: [
                        (picUrl == null)
                            ? CircleAvatar(
                                radius: 20,
                                backgroundImage: AssetImage(
                                  'assets/images/guest.png',
                                ),
                              )
                            : CircleAvatar(
                                radius: 60,
                                backgroundImage: NetworkImage(
                                  picUrl.toString(),
                                ),
                              ),

                        (name != null) ? Text(name.toString()) : Text('Guest'),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                flex: 1,
                child: GlassCard(
                  clip: Clip.antiAlias,
                  margin: EdgeInsets.zero,
                  child: TextField(
                    controller: TextEditingController(text: operation),
                    textAlign: TextAlign.right,
                    readOnly: true,
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                    decoration: InputDecoration(border: InputBorder.none),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                flex: 1,
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: SizedBox.expand(
                          child: GlassButton(
                            onPressed: () {
                              setState(() {
                                operation += '1';
                                if (operation.startsWith('0')) {
                                  operation = operation.substring(1);
                                }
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
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.green,
                          onPressed: () {
                            setState(() {
                              operation += '2';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.green,
                          onPressed: () {
                            setState(() {
                              operation += '3';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),

                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.red,
                          onPressed: () {
                            setState(() {
                              operation = '0';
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
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.green,
                          onPressed: () {
                            setState(() {
                              operation += '4';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.green,
                          onPressed: () {
                            setState(() {
                              operation += '5';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.green,
                          onPressed: () {
                            setState(() {
                              operation += '6';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.yellow,
                          onPressed: () {
                            setState(() {
                              operation += '*';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.green,
                          onPressed: () {
                            setState(() {
                              operation += '7';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.green,
                          onPressed: () {
                            setState(() {
                              operation += '8';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.green,
                          onPressed: () {
                            setState(() {
                              operation += '9';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.yellow,
                          onPressed: () {
                            setState(() {
                              operation += '/';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.yellow,
                          onPressed: () {
                            setState(() {
                              operation += '+';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    SizedBox(height: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.green,
                          onPressed: () {
                            setState(() {
                              operation += '0';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    SizedBox(height: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.yellow,
                          onPressed: () {
                            setState(() {
                              operation += '-';
                              if (operation.startsWith('0')) {
                                operation = operation.substring(1);
                              }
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
                    ),
                    SizedBox(width: 10),
                    SizedBox(height: 10),
                    Expanded(
                      flex: 1,
                      child: GlassCard(
                        padding: EdgeInsets.all(0),
                        child: GlassButton(
                          color: Colors.yellow,
                          onPressed: () {
                            setState(() {
                              ExpressionParser p = GrammarParser();
                              Expression exp = p.parse(operation);
                              ContextModel cm = ContextModel();
                              RealEvaluator eval = RealEvaluator(cm);
                              operation = eval.evaluate(exp).toString();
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
                    ),
                  ],
                ),
              ),
              Expanded(flex: 1, child: Row(children: [SizedBox()])),
            ],
          ),
        ),
      ),
    );
  }
}
