import 'package:jolly_podcast/models/page_link.dart';
import 'package:jolly_podcast/models/podcast.dart';

class PodcastPage {
  final List<Podcast>? data;
  final int? currentPage;
  final String? firstPageUrl;
  final int? from;
  final int? lastPage;
  final String? lastPageUrl;
  final List<PageLink>? links;
  final String? nextPageUrl;
  final String? path;
  final int? perPage;
  final String? prevPageUrl;
  final int? to;
  final int? total;

  PodcastPage({
    this.data,
    this.currentPage,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory PodcastPage.fromJson(Map<String, dynamic> json) {
    return PodcastPage(
      data: json['data'] != null
          ? List<Podcast>.from(
        json['data'].map((x) => Podcast.fromJson(x)),
      )
          : null,
      currentPage: json['current_page'],
      firstPageUrl: json['first_page_url'],
      from: json['from'],
      lastPage: json['last_page'],
      lastPageUrl: json['last_page_url'],
      links: json['links'] != null
          ? List<PageLink>.from(
        json['links'].map((x) => PageLink.fromJson(x)),
      )
          : null,
      nextPageUrl: json['next_page_url'],
      path: json['path'],
      perPage: json['per_page'],
      prevPageUrl: json['prev_page_url'],
      to: json['to'],
      total: json['total'],
    );
  }
}
