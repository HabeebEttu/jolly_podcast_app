class Podcast {
  final int? id;
  final String? name;
  final String? description;
  final String? imageUrl;
  final int? episodeCount;

  Podcast({
    this.id,
    this.name,
    this.description,
    this.imageUrl,
    this.episodeCount,
  });

  factory Podcast.fromJson(Map<String, dynamic> json) {
    return Podcast(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      imageUrl: json['image_url'],
      episodeCount: json['episode_count'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image_url': imageUrl,
      'episode_count': episodeCount,
    };
  }
}
