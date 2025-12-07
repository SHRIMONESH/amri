class ExplorePost {
  final String id;
  final String source;
  final String content;
  final String? imageUrl;
  final String? address;
  final DateTime createdAt;

  ExplorePost({
    required this.id,
    required this.source,
    required this.content,
    this.imageUrl,
    this.address,
    required this.createdAt,
  });

  factory ExplorePost.fromJson(Map<String, dynamic> json) {
    return ExplorePost(
      id: json['id'],
      source: json['source'],
      content: json['content'],
      imageUrl: json['image_url'],
      address: json['geo_location']?['address'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
