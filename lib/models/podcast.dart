
import 'package:jolly_podcast/models/publisher.dart';

class Podcast {
  final int? id;
  final int? userId;
  final String? title;
  final String? author;
  final String? categoryName;
  final String? categoryType;
  final String? pictureUrl;
  final String? coverPictureUrl;
  final String? description;
  final dynamic embeddablePlayerSettings;
  final String? createdAt;
  final String? updatedAt;
  final int? subscriberCount;
  final Publisher? publisher;

  Podcast({
    this.id,
    this.userId,
    this.title,
    this.author,
    this.categoryName,
    this.categoryType,
    this.pictureUrl,
    this.coverPictureUrl,
    this.description,
    this.embeddablePlayerSettings,
    this.createdAt,
    this.updatedAt,
    this.subscriberCount,
    this.publisher,
  });

  factory Podcast.fromJson(Map<String, dynamic> json) {
    return Podcast(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'],
      author: json['author'],
      categoryName: json['category_name'],
      categoryType: json['category_type'],
      pictureUrl: json['picture_url'],
      coverPictureUrl: json['cover_picture_url'],
      description: json['description'],
      embeddablePlayerSettings: json['embeddable_player_settings'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      subscriberCount: json['subscriber_count'],
      publisher: json['publisher'] != null
          ? Publisher.fromJson(json['publisher'])
          : null,
    );
  }
}
