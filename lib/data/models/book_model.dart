import 'package:equatable/equatable.dart';

class Book extends Equatable {
  final String title;
  final List<String> authors;
  final int? coverId;
  final String key;

  const Book({
    required this.title,
    required this.authors,
    this.coverId,
    required this.key,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    List<String> authorsList = [];
    if (json['authors'] != null) {
      authorsList = (json['authors'] as List)
          .map((author) => author['name'] as String)
          .toList();
    }

    return Book(
      title: json['title'] ?? 'Unknown Title',
      authors: authorsList,
      coverId: json['cover_id'],
      key: json['key'] ?? '',
    );
  }

  String get coverUrl {
    if (coverId == null) {
      return 'https://via.placeholder.com/150'; // Placeholder if no cover
    }
    return 'https://covers.openlibrary.org/b/id/$coverId-L.jpg';
  }

  @override
  List<Object?> get props => [title, authors, coverId, key];
}
