import 'package:freezed_annotation/freezed_annotation.dart';

part 'post.freezed.dart';
part 'post.g.dart';

@freezed
abstract class Post with _$Post {
  const factory Post({
    required String id,
    required String authorId,
    String? authorName,
    String? authorPhotoUrl,
    
    // Updated Fields
    String? title,
    required String content, // Main description
    String? type, // 'hackathon', 'competition', 'announcement'
    String? bannerUrl, // Replaces imageUrl for clarity
    String? registrationLink,
    DateTime? deadline,
    String? location,
    @Default([]) List<String> tags,
    
    DateTime? createdAt,
  }) = _Post;

  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);
}
