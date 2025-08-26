import '../../domain/models/book.dart';
import '../../domain/repositories/book_repository_interface.dart';

class BookRepository implements BookRepositoryInterface {
  final List<Book> _books = [];

  @override
  Future<List<Book>> getBooks() async {
    // Simulate async operation
    await Future.delayed(const Duration(milliseconds: 100));
    return List.unmodifiable(_books);
  }

  @override
  Future<void> addBook(Book book) async {
    // Simulate async operation
    await Future.delayed(const Duration(milliseconds: 100));
    _books.add(book);
  }

  @override
  Future<void> clearBooks() async {
    // Simulate async operation
    await Future.delayed(const Duration(milliseconds: 100));
    _books.clear();
  }
}
