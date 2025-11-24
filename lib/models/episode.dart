class Episode {
  final int? id;
  final String? title;
  final String? description;
  final String? audioUrl;
  final int? podcastId;
  final String? publishedAt;
  final int? duration;

  Episode({
    this.id,
    this.title,
    this.description,
    this.audioUrl,
    this.podcastId,
    this.publishedAt,
    this.duration,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      audioUrl: json['audio_url'],
      podcastId: json['podcast_id'],
      publishedAt: json['published_at'],
      duration: json['duration'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'audio_url': audioUrl,
      'podcast_id': podcastId,
      'published_at': publishedAt,
      'duration': duration,
    };
  }
}
