import 'package:jolly_podcast_app/models/podcast.dart';

class PodcastListResponse {
  final List<Podcast> podcasts;
  final int? page;
  final int? perPage;
  final int? total;

  PodcastListResponse({required this.podcasts, this.page, this.perPage, this.total});

  factory PodcastListResponse.fromJson(Map<String, dynamic> json) {
    return PodcastListResponse(
      podcasts:
          (json['data'] as List<dynamic>?)
              ?.map((p) => Podcast.fromJson(p))
              .toList() ??
          [],
      page: json['page'],
      perPage: json['per_page'],
      total: json['total'],
    );
  }
}
