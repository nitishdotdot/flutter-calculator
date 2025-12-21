import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';
import 'main.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignupState();
}

Future<void> createFirebaseUser(
  TextEditingController userEmail,
  TextEditingController userPassword,
  BuildContext context,
) async {
  try {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: userEmail.text,
      password: userPassword.text,
    );

    Navigator.pop(context);
  } catch (e) {
    print('error');
  }
}

class _SignupState extends State<SignUp> {
  final TextEditingController userEmail = TextEditingController();
  final TextEditingController userPassword = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,
      appBar: AppBar(title: Text('Sign Up')),
      body: Center(
        child: SizedBox(
          height: 400,
          width: 300,
          child: Card(
            elevation: 50,
            color: Colors.amber,
            child: Column(
              children: [
                SizedBox(height: 10),
                SizedBox(
                  width: 250,
                  child: TextField(
                    controller: userEmail,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: 250,
                  child: TextField(
                    controller: userPassword,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'password',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    createFirebaseUser(userEmail, userPassword, context);
                  },
                  child: Text('submit'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
