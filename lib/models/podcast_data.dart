import 'package:jolly_podcast/models/podcast_page.dart';

class PodcastData {
  final String? message;
  final PodcastPage? data;

  PodcastData({this.message, this.data});

  factory PodcastData.fromJson(Map<String, dynamic> json) {
    return PodcastData(
      message: json['message'],
      data: json['data'] != null
          ? PodcastPage.fromJson(json['data'])
          : null,
    );
  }
}
