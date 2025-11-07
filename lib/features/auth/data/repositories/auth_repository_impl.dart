import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

import '../../../../core/models/user_model.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<firebase_auth.UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await remoteDataSource.signInWithEmailAndPassword(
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
    return await remoteDataSource.signUpWithEmailAndPassword(
      email: email,
      password: password,
      displayName: displayName,
    );
  }

  @override
  Future<void> signOut() async {
    await remoteDataSource.signOut();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final userModel = await remoteDataSource.getCurrentUser();
    if (userModel == null) return null;

    return UserEntity(
      id: userModel.id,
      email: userModel.email,
      displayName: userModel.displayName,
      avatarUrl: userModel.avatarUrl,
      preferredTheme: userModel.preferredTheme,
      createdAt: userModel.createdAt,
    );
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await remoteDataSource.sendPasswordResetEmail(email);
  }

  @override
  Future<firebase_auth.UserCredential> signInWithGoogle() async {
    return await remoteDataSource.signInWithGoogle();
  }

  @override
  Stream<firebase_auth.User?> get authStateChanges => remoteDataSource.authStateChanges;
}

