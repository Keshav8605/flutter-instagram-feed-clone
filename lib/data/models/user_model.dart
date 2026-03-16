import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'user_model.g.dart';

/// Represents an Instagram user profile.
///
/// Used in posts, stories, comments, and anywhere a user
/// identity needs to be displayed.
///
/// Hive TypeId: 0
@HiveType(typeId: 0)
class UserModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String username;

  @HiveField(2)
  final String displayName;

  @HiveField(3)
  final String avatarUrl;

  @HiveField(4)
  final bool isVerified;

  @HiveField(5)
  final bool isFollowed;

  const UserModel({
    required this.id,
    required this.username,
    required this.displayName,
    required this.avatarUrl,
    this.isVerified = false,
    this.isFollowed = false,
  });

  // JSON Serialization

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      username: json['username'] as String? ?? '',
      displayName: json['display_name'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String? ?? '',
      isVerified: json['is_verified'] as bool? ?? false,
      isFollowed: json['is_followed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'display_name': displayName,
      'avatar_url': avatarUrl,
      'is_verified': isVerified,
      'is_followed': isFollowed,
    };
  }

  // Copy With

  UserModel copyWith({
    String? id,
    String? username,
    String? displayName,
    String? avatarUrl,
    bool? isVerified,
    bool? isFollowed,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isVerified: isVerified ?? this.isVerified,
      isFollowed: isFollowed ?? this.isFollowed,
    );
  }

  // Equatable

  @override
  List<Object?> get props => [
        id,
        username,
        displayName,
        avatarUrl,
        isVerified,
        isFollowed,
      ];

  @override
  String toString() => 'UserModel(id: $id, username: $username)';
}
