import '../models/book.dart';

abstract class BookRepositoryInterface {
  Future<List<Book>> getBooks();
  Future<void> addBook(Book book);
  Future<void> clearBooks();
}
