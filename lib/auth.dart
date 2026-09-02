import 'package:firebase_core/firebase_core.dart';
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
  SignInWithGoogleImplementation._();
  static final SignInWithGoogleImplementation x =
      SignInWithGoogleImplementation._();
  factory SignInWithGoogleImplementation() {
    return x;
  }

  final GoogleSignIn googleSignIn = GoogleSignIn();
  User? user;

  Future<User?> signInWithGoogle(BuildContext context) async {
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
      UserCredential? userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);
      user = userCredential.user;
      if (user != null) {
        return user;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future signOut() async {
    await googleSignIn.signOut();
  }
}
