import 'package:jolly_podcast/models/podcast_data.dart';

class PodcastResponse {
  final String? message;
  final PodcastData?  data;

  PodcastResponse({this.message, this.data});

  factory PodcastResponse.fromJson(Map<String, dynamic> json) {
    return PodcastResponse(
      message: json['message'],
      data: json['data'] != null
          ? PodcastData.fromJson(json['data'])
          : null,
    );
  }
}

