import 'package:flutter/material.dart';
import 'MyHomePage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';
import 'package:google_sign_in/google_sign_in.dart';

Future<User?> validateFirebaseUser(
  TextEditingController userEmail,
  TextEditingController userPassword,
) async {
  try {
    final UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(
          email: userEmail.text.trim(),
          password: userPassword.text.trim(),
        );
    User? user = userCredential.user;
    if (user != null) {
      return user;
    } else {
      return null;
    }
  } catch (e) {
    return null;
  }
}

class SignInWithGoogleImplementation {
  final GoogleSignIn googleSignIn = GoogleSignIn();

  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      final GoogleSignInAuthentication googleAuth =
          await googleUser!.authentication;
      final idToken = googleAuth.idToken;
      final accessToken = googleAuth.accessToken;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: idToken,
        accessToken: accessToken,
      );
      final UserCredential usercredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MyHomePage()),
      );
    } catch (e) {
      print(e);
    }
  }
}
