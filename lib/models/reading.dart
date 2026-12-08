class Reading {
  const Reading({
    required this.id,
    required this.category,
    required this.title,
    required this.body,
    required this.createdAt,
    this.isFavorite = false,
  });

  final String id;
  final String category;
  final String title;
  final String body;
  final String createdAt;
  final bool isFavorite;

  Reading copyWith({bool? isFavorite}) => Reading(
        id: id,
        category: category,
        title: title,
        body: body,
        createdAt: createdAt,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'title': title,
        'body': body,
        'createdAt': createdAt,
        'isFavorite': isFavorite,
      };

  factory Reading.fromJson(Map<String, dynamic> json) => Reading(
        id: json['id'] as String? ?? DateTime.now().microsecondsSinceEpoch.toString(),
        category: json['category'] as String? ?? 'general',
        title: json['title'] as String? ?? 'Reading',
        body: json['body'] as String? ?? '',
        createdAt: json['createdAt'] as String? ?? '',
        isFavorite: json['isFavorite'] as bool? ?? false,
      );
}
