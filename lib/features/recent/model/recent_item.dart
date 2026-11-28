class RecentItem {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String date;
  final String status;
  final String category;

  const RecentItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.date,
    required this.status,
    required this.category,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'subtitle': subtitle,
    'imageUrl': imageUrl,
    'date': date,
    'status': status,
    'category': category,
  };

  factory RecentItem.fromMap(Map<String, dynamic> map) {
    return RecentItem(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      subtitle: map['subtitle'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      date: map['date'] ?? '',
      status: map['status'] ?? 'Completed',
      category: map['category'] ?? '',
    );
  }
}
