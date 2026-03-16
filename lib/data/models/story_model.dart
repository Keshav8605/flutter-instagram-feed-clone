import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

import 'user_model.dart';

part 'story_model.g.dart';

/// Represents a single Instagram story.
///
/// Groups under a [UserModel] in the story tray UI.
///
/// Hive TypeId: 3
@HiveType(typeId: 3)
class StoryModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final UserModel user;

  @HiveField(2)
  final String imageUrl;

  @HiveField(3)
  final DateTime timestamp;

  @HiveField(4)
  final bool isViewed;

  @HiveField(5)
  final bool hasStory;

  const StoryModel({
    required this.id,
    required this.user,
    required this.imageUrl,
    required this.timestamp,
    this.isViewed = false,
    this.hasStory = true,
  });

  // JSON Serialization

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      id: json['id'] as String? ?? '',
      user: UserModel.fromJson(
        json['user'] as Map<String, dynamic>? ?? {},
      ),
      imageUrl: json['image_url'] as String? ?? '',
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'] as String)
          : DateTime.now(),
      isViewed: json['is_viewed'] as bool? ?? false,
      hasStory: json['has_story'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user.toJson(),
      'image_url': imageUrl,
      'timestamp': timestamp.toIso8601String(),
      'is_viewed': isViewed,
      'has_story': hasStory,
    };
  }

  // Copy With

  StoryModel copyWith({
    String? id,
    UserModel? user,
    String? imageUrl,
    DateTime? timestamp,
    bool? isViewed,
    bool? hasStory,
  }) {
    return StoryModel(
      id: id ?? this.id,
      user: user ?? this.user,
      imageUrl: imageUrl ?? this.imageUrl,
      timestamp: timestamp ?? this.timestamp,
      isViewed: isViewed ?? this.isViewed,
      hasStory: hasStory ?? this.hasStory,
    );
  }

  // Equatable

  @override
  List<Object?> get props => [
        id,
        user,
        imageUrl,
        timestamp,
        isViewed,
        hasStory,
      ];

  @override
  String toString() =>
      'StoryModel(id: $id, user: ${user.username}, viewed: $isViewed)';
}
