class Episode {
  final int? id;
  final int? podcastId;
  final String? contentUrl;
  final String? title;
  final String? season;
  final String? number;
  final String? pictureUrl;
  final String? coverPictureUrl;
  final String? description;
  final bool? explicit;
  final int? duration;
  final String? createdAt;
  final String? updatedAt;
  final int? playCount;
  final int? likeCount;
  final dynamic averageRating;
  final String? publishedAt;

  Episode({
    this.id,
    this.podcastId,
    this.contentUrl,
    this.title,
    this.season,
    this.number,
    this.pictureUrl,
    this.coverPictureUrl,
    this.description,
    this.explicit,
    this.duration,
    this.createdAt,
    this.updatedAt,
    this.playCount,
    this.likeCount,
    this.averageRating,
    this.publishedAt,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id'],
      podcastId: json['podcast_id'],
      contentUrl: json['content_url'],
      title: json['title'],
      season: json['season'],
      number: json['number'],
      pictureUrl: json['picture_url'],
      coverPictureUrl: json['cover_picture_url'],
      description: json['description'],
      explicit: json['explicit'],
      duration: json['duration'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      playCount: json['play_count'],
      likeCount: json['like_count'],
      averageRating: json['average_rating'],
      publishedAt: json['published_at'],
    );
  }

  String get audioUrl => contentUrl ?? '';
  String get thumbnail => pictureUrl ?? '';
  
  String get formattedDuration {
    if (duration == null) return '0 minutes';
    final minutes = (duration! / 60).round();
    return '$minutes minutes';
  }
}
