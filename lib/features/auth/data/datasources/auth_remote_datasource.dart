import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

import '../../../../core/models/user_model.dart';

abstract class AuthRemoteDataSource {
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

  Future<UserModel?> getCurrentUser();

  Future<void> sendPasswordResetEmail(String email);

  Future<firebase_auth.UserCredential> signInWithGoogle();

  Stream<firebase_auth.User?> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final firebase_auth.FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
  });

  @override
  Future<firebase_auth.UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<firebase_auth.UserCredential> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final userCredential = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Create user document in Firestore
    if (userCredential.user != null) {
      final userModel = UserModel(
        id: userCredential.user!.uid,
        email: email,
        displayName: displayName,
        preferredTheme: 'light',
        createdAt: DateTime.now(),
      );

      await firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(userModel.toFirestore());

      // Initialize gamification stats
      await firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .collection('gamification_stats')
          .doc('summary')
          .set({
        'totalPoints': 0,
        'tasksCompleted': 0,
        'currentStreak': 0,
        'longestStreak': 0,
        'badgesEarned': [],
        'level': 1,
        'lastTaskCompletedAt': Timestamp.fromDate(DateTime.now()),
        'lastLoginDate': Timestamp.fromDate(DateTime.now()),
      });
    }

    return userCredential;
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = firebaseAuth.currentUser;
    if (user == null) return null;

    final doc = await firestore.collection('users').doc(user.uid).get();
    if (!doc.exists) return null;

    return UserModel.fromFirestore(doc);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<firebase_auth.UserCredential> signInWithGoogle() async {
    // This will be implemented with google_sign_in package
    // For now, throw an exception
    throw UnimplementedError('Google Sign In not yet implemented');
  }

  @override
  Stream<firebase_auth.User?> get authStateChanges => firebaseAuth.authStateChanges();
}

