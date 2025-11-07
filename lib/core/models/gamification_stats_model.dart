import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class GamificationStatsModel extends Equatable {
  final String userId;
  final int totalPoints;
  final int tasksCompleted;
  final int currentStreak;
  final int longestStreak;
  final List<String> badgesEarned;
  final int level;
  final DateTime lastTaskCompletedAt;
  final DateTime lastLoginDate;

  const GamificationStatsModel({
    required this.userId,
    this.totalPoints = 0,
    this.tasksCompleted = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.badgesEarned = const [],
    this.level = 1,
    required this.lastTaskCompletedAt,
    required this.lastLoginDate,
  });

  factory GamificationStatsModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return GamificationStatsModel(
      userId: doc.id,
      totalPoints: data['totalPoints'] ?? 0,
      tasksCompleted: data['tasksCompleted'] ?? 0,
      currentStreak: data['currentStreak'] ?? 0,
      longestStreak: data['longestStreak'] ?? 0,
      badgesEarned: List<String>.from(data['badgesEarned'] ?? []),
      level: data['level'] ?? 1,
      lastTaskCompletedAt: data['lastTaskCompletedAt'] != null
          ? (data['lastTaskCompletedAt'] as Timestamp).toDate()
          : DateTime.now(),
      lastLoginDate: data['lastLoginDate'] != null
          ? (data['lastLoginDate'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'totalPoints': totalPoints,
      'tasksCompleted': tasksCompleted,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'badgesEarned': badgesEarned,
      'level': level,
      'lastTaskCompletedAt': Timestamp.fromDate(lastTaskCompletedAt),
      'lastLoginDate': Timestamp.fromDate(lastLoginDate),
    };
  }

  // Calculate level based on total points (100 points per level)
  int get calculatedLevel => (totalPoints / 100).floor() + 1;

  // Points needed for next level
  int get pointsForNextLevel => (level * 100) - totalPoints;

  GamificationStatsModel copyWith({
    String? userId,
    int? totalPoints,
    int? tasksCompleted,
    int? currentStreak,
    int? longestStreak,
    List<String>? badgesEarned,
    int? level,
    DateTime? lastTaskCompletedAt,
    DateTime? lastLoginDate,
  }) {
    return GamificationStatsModel(
      userId: userId ?? this.userId,
      totalPoints: totalPoints ?? this.totalPoints,
      tasksCompleted: tasksCompleted ?? this.tasksCompleted,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      badgesEarned: badgesEarned ?? this.badgesEarned,
      level: level ?? this.level,
      lastTaskCompletedAt: lastTaskCompletedAt ?? this.lastTaskCompletedAt,
      lastLoginDate: lastLoginDate ?? this.lastLoginDate,
    );
  }

  @override
  List<Object?> get props => [
        userId,
        totalPoints,
        tasksCompleted,
        currentStreak,
        longestStreak,
        badgesEarned,
        level,
        lastTaskCompletedAt,
        lastLoginDate,
      ];
}

