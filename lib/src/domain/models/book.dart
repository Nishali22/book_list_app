class Book {
  final String title;
  final String author;

  Book({required this.title, required this.author});

  @override
  String toString() {
    return 'Book(title: $title, author: $author)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Book && other.title == title && other.author == author;
  }

  @override
  int get hashCode => title.hashCode ^ author.hashCode;
}
