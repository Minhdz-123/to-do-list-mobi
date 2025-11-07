import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String? displayName;
  final String? avatarUrl;
  final String preferredTheme;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.email,
    this.displayName,
    this.avatarUrl,
    this.preferredTheme = 'light',
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, email, displayName, avatarUrl, preferredTheme, createdAt];
}

