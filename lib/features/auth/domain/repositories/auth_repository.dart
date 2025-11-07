import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<firebase_auth.UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<firebase_auth.UserCredential> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String displayName,
  });

  Future<void> signOut();

  Future<UserEntity?> getCurrentUser();

  Future<void> sendPasswordResetEmail(String email);

  Future<firebase_auth.UserCredential> signInWithGoogle();

  Stream<firebase_auth.User?> get authStateChanges;
}

