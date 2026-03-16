import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

import 'media_item_model.dart';
import 'user_model.dart';

part 'post_model.g.dart';

/// Represents a single Instagram feed post.
///
/// Supports single-image and carousel posts via [mediaItems],
/// with engagement state ([isLiked], [isSaved]) for reactive UI updates.
///
/// Hive TypeId: 4
@HiveType(typeId: 4)
class PostModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final UserModel user;

  @HiveField(2)
  final String caption;

  @HiveField(3)
  final List<MediaItemModel> mediaItems;

  @HiveField(4)
  final int likeCount;

  @HiveField(5)
  final int commentCount;

  @HiveField(6)
  final bool isLiked;

  @HiveField(7)
  final bool isSaved;

  @HiveField(8)
  final DateTime timestamp;

  @HiveField(9)
  final String? location;

  const PostModel({
    required this.id,
    required this.user,
    required this.caption,
    required this.mediaItems,
    this.likeCount = 0,
    this.commentCount = 0,
    this.isLiked = false,
    this.isSaved = false,
    required this.timestamp,
    this.location,
  });

  /// Whether this post has multiple media items (carousel).
  bool get isCarousel => mediaItems.length > 1;

  /// URL of the first media item — convenience getter.
  String get primaryImageUrl =>
      mediaItems.isNotEmpty ? mediaItems.first.imageUrl : '';

  // JSON Serialization

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] as String? ?? '',
      user: UserModel.fromJson(
        json['user'] as Map<String, dynamic>? ?? {},
      ),
      caption: json['caption'] as String? ?? '',
      mediaItems: (json['media_items'] as List<dynamic>?)
              ?.map((item) =>
                  MediaItemModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      likeCount: json['like_count'] as int? ?? 0,
      commentCount: json['comment_count'] as int? ?? 0,
      isLiked: json['is_liked'] as bool? ?? false,
      isSaved: json['is_saved'] as bool? ?? false,
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'] as String)
          : DateTime.now(),
      location: json['location'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user.toJson(),
      'caption': caption,
      'media_items': mediaItems.map((item) => item.toJson()).toList(),
      'like_count': likeCount,
      'comment_count': commentCount,
      'is_liked': isLiked,
      'is_saved': isSaved,
      'timestamp': timestamp.toIso8601String(),
      'location': location,
    };
  }

  // Copy With

  PostModel copyWith({
    String? id,
    UserModel? user,
    String? caption,
    List<MediaItemModel>? mediaItems,
    int? likeCount,
    int? commentCount,
    bool? isLiked,
    bool? isSaved,
    DateTime? timestamp,
    String? location,
  }) {
    return PostModel(
      id: id ?? this.id,
      user: user ?? this.user,
      caption: caption ?? this.caption,
      mediaItems: mediaItems ?? this.mediaItems,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
      timestamp: timestamp ?? this.timestamp,
      location: location ?? this.location,
    );
  }

  // Equatable

  @override
  List<Object?> get props => [
        id,
        user,
        caption,
        mediaItems,
        likeCount,
        commentCount,
        isLiked,
        isSaved,
        timestamp,
        location,
      ];

  @override
  String toString() =>
      'PostModel(id: $id, user: ${user.username}, media: ${mediaItems.length}, '
      'likes: $likeCount, comments: $commentCount)';
}
