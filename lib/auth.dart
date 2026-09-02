import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';
import 'package:google_sign_in/google_sign_in.dart';

class Auth {
  Auth._();
  static final Auth x = Auth._();
  factory Auth() => x;

  final GoogleSignIn googleSignIn = GoogleSignIn();
  String? name;
  String? picUrl;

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
      User? user = userCredential.user;
      if (user != null) {
        name = user.displayName.toString();
        picUrl = user.photoURL.toString();
        return user;
      } else {
        name = null;
        picUrl = null;
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future signOut() async {
    await googleSignIn.signOut();
  }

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
        name = user.displayName;
        picUrl = null;
        return user;
      } else {
        name = null;
        picUrl = null;
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
