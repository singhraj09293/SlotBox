import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/rendering.dart';

String firendlyError(Object e) {
  debugPrint('Error $e');
  if (e is FirebaseAuthException) {
    if (e.code == 'network-request-failed') {
      return 'No internet connection. Check your network and try again.';
    }
    if (e.code == 'invalid-credential' ||
        e.code == 'wrong-password' ||
        e.code == 'user-not-found') {
      return 'Wrong email or password.';
    }
    if (e.code == 'email-already-in-use') {
      return 'This email is already registered.';
    }
    if (e.code == 'weak-password') {
      return 'Password is too weak.';
    }
    if (e.code == 'invalid-email') {
      return 'Enter a valid email address.';
    }
    if (e.code == 'too-many-requests') {
      return 'Too many attempts. Please wait a bit and try again.';
    }
  }
  if (e is FirebaseException) {
    if (e.code == 'unavailable') {
      return 'No internet connection. Check your network and try again.';
    }
    if (e.code == 'permission-denied') {
      return "You don't have permission to do that.";
    }
  }
  if (e is TimeoutException) {
    return 'This is taking too long. Check your internet and try again.';
  }
  final text = e.toString();
  if (text.startsWith('Exception: ')) {
    return text.replaceFirst('Exception: ', '');
  }
  return 'Something went wrong. Please try again.';
}
