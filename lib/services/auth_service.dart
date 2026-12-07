import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart' as model;

class AuthService {
  final auth.FirebaseAuth _firebaseAuth = auth.FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Create user model from Firebase user
  model.User? _userFromFirebase(auth.User? user, String? role) {
    if (user == null) return null;
    return model.User(
      id: user.uid,
      name: user.displayName ?? '',
      email: user.email ?? '',
      role: role ?? 'user',
      profilePicture: user.photoURL,
    );
  }

  // Auth stream
  Stream<auth.User?> get user {
    return _firebaseAuth.authStateChanges();
  }

  // Get current user role
  Future<String> getUserRole(String uid) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        return doc.get('role') ?? 'user';
      }
      return 'user';
    } catch (e) {
      return 'user';
    }
  }

  // Sign up
  Future<model.User?> signUp(String name, String email, String password) async {
    try {
      auth.UserCredential result =
          await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      auth.User? user = result.user;

      if (user != null) {
        // Update display name
        await user.updateDisplayName(name);

        // Create user document in Firestore
        model.User newUser = model.User(
          id: user.uid,
          name: name,
          email: email,
          role: 'user', // Default role
        );

        await _firestore
            .collection('users')
            .doc(user.uid)
            .set(newUser.toJson());

        return newUser;
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Sign in
  Future<model.User?> signIn(String email, String password) async {
    try {
      auth.UserCredential result =
          await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      auth.User? user = result.user;

      if (user != null) {
        String role = await getUserRole(user.uid);
        DocumentSnapshot doc =
            await _firestore.collection('users').doc(user.uid).get();

        if (doc.exists) {
          return model.User.fromJson(doc.data() as Map<String, dynamic>);
        }

        return _userFromFirebase(user, role);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  // Get current user
  Future<Map<String, dynamic>?> getCurrentUser() async {
    final auth.User? firebaseUser = _firebaseAuth.currentUser;
    if (firebaseUser != null) {
      String role = await getUserRole(firebaseUser.uid);
      DocumentSnapshot doc =
          await _firestore.collection('users').doc(firebaseUser.uid).get();

      if (doc.exists) {
        model.User user =
            model.User.fromJson(doc.data() as Map<String, dynamic>);
        return user.toJson();
      }

      model.User? user = _userFromFirebase(firebaseUser, role);
      return user?.toJson();
    }
    return null;
  }

  // Update profile
  Future<void> updateProfile(String name, String? profileImagePath) async {
    final auth.User? firebaseUser = _firebaseAuth.currentUser;
    if (firebaseUser != null) {
      // Update display name in Firebase Auth
      await firebaseUser.updateDisplayName(name);

      // Update in Firestore
      Map<String, dynamic> updateData = {'name': name};
      if (profileImagePath != null) {
        updateData['profilePicture'] = profileImagePath;
      }

      await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .update(updateData);
    }
  }

  // Reset password
  Future<Map<String, dynamic>> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return {'success': true, 'message': 'Password reset email sent'};
    } catch (e) {
      String message = 'Failed to send reset email';
      if (e is auth.FirebaseAuthException) {
        if (e.code == 'user-not-found') {
          message = 'No account found with this email';
        } else if (e.code == 'invalid-email') {
          message = 'Invalid email address';
        }
      }
      return {'success': false, 'message': message};
    }
  }

  // Show message
  static void showMessage(BuildContext context, String message,
      {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }
}
