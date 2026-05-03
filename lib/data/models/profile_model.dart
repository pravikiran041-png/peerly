import 'campus_model.dart';

class ProfileModel {
  final String id;
  final String? campusId;
  final String username;
  final String? displayName;
  final String? avatarUrl;
  final String? bio;
  final int? yearOfStudy;
  final String? department;
  final bool isVerified;
  final bool isAdmin;
  final int reputationScore;
  final String? fcmToken;
  final DateTime createdAt;
  final CampusModel? campus;

  ProfileModel({
    required this.id,
    this.campusId,
    required this.username,
    this.displayName,
    this.avatarUrl,
    this.bio,
    this.yearOfStudy,
    this.department,
    this.isVerified = false,
    this.isAdmin = false,
    this.reputationScore = 0,
    this.fcmToken,
    required this.createdAt,
    this.campus,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      campusId: json['campus_id'],
      username: json['username'],
      displayName: json['display_name'],
      avatarUrl: json['avatar_url'],
      bio: json['bio'],
      yearOfStudy: json['year_of_study'],
      department: json['department'],
      isVerified: json['is_verified'] ?? false,
      isAdmin: json['is_admin'] ?? false,
      reputationScore: json['reputation_score'] ?? 0,
      fcmToken: json['fcm_token'],
      createdAt: DateTime.parse(json['created_at']),
      campus: json['campuses'] != null ? CampusModel.fromJson(json['campuses']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'campus_id': campusId,
      'username': username,
      'display_name': displayName,
      'avatar_url': avatarUrl,
      'bio': bio,
      'year_of_study': yearOfStudy,
      'department': department,
      'is_verified': isVerified,
      'is_admin': isAdmin,
      'reputation_score': reputationScore,
      'fcm_token': fcmToken,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
