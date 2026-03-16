import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'media_item_model.g.dart';

/// Enum representing the type of media in a post.
///
/// Currently supports images; video support is scaffolded
/// for future implementation.
///
/// Hive TypeId: 1
@HiveType(typeId: 1)
enum MediaType {
  @HiveField(0)
  image,

  @HiveField(1)
  video,
}

/// A single media item (image or video) within a post's carousel.
///
/// Hive TypeId: 2
@HiveType(typeId: 2)
class MediaItemModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String imageUrl;

  @HiveField(2)
  final MediaType mediaType;

  @HiveField(3)
  final double? aspectRatio;

  @HiveField(4)
  final String? thumbnailUrl;

  const MediaItemModel({
    required this.id,
    required this.imageUrl,
    this.mediaType = MediaType.image,
    this.aspectRatio,
    this.thumbnailUrl,
  });

  // JSON Serialization

  factory MediaItemModel.fromJson(Map<String, dynamic> json) {
    return MediaItemModel(
      id: json['id'] as String? ?? '',
      imageUrl: json['image_url'] as String? ?? '',
      mediaType: _parseMediaType(json['media_type'] as String?),
      aspectRatio: (json['aspect_ratio'] as num?)?.toDouble(),
      thumbnailUrl: json['thumbnail_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image_url': imageUrl,
      'media_type': mediaType.name,
      'aspect_ratio': aspectRatio,
      'thumbnail_url': thumbnailUrl,
    };
  }

  static MediaType _parseMediaType(String? value) {
    switch (value) {
      case 'video':
        return MediaType.video;
      case 'image':
      default:
        return MediaType.image;
    }
  }

  // Copy With

  MediaItemModel copyWith({
    String? id,
    String? imageUrl,
    MediaType? mediaType,
    double? aspectRatio,
    String? thumbnailUrl,
  }) {
    return MediaItemModel(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      mediaType: mediaType ?? this.mediaType,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
    );
  }

  // Equatable

  @override
  List<Object?> get props => [
        id,
        imageUrl,
        mediaType,
        aspectRatio,
        thumbnailUrl,
      ];

  @override
  String toString() =>
      'MediaItemModel(id: $id, type: ${mediaType.name}, url: $imageUrl)';
}
