class SearchHistory {
  final String id;
  final String query;
  final DateTime searchedAt;
  final String type; // 'city', 'attraction', 'general'

  SearchHistory({
    required this.id,
    required this.query,
    required this.searchedAt,
    this.type = 'general',
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'query': query,
      'searchedAt': searchedAt.toIso8601String(),
      'type': type,
    };
  }

  // Create from JSON
  factory SearchHistory.fromJson(Map<String, dynamic> json) {
    return SearchHistory(
      id: json['id'],
      query: json['query'],
      searchedAt: DateTime.parse(json['searchedAt']),
      type: json['type'] ?? 'general',
    );
  }

  // Get time ago string
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(searchedAt);

    if (difference.inDays > 7) {
      return '${(difference.inDays / 7).floor()} ${(difference.inDays / 7).floor() == 1 ? 'week' : 'weeks'} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'Just now';
    }
  }
}
