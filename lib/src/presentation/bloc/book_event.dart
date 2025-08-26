import 'package:equatable/equatable.dart';
import '../../domain/models/book.dart';

abstract class BookEvent extends Equatable {
  const BookEvent();

  @override
  List<Object?> get props => [];
}

class LoadBooks extends BookEvent {
  const LoadBooks();
}

class AddBook extends BookEvent {
  final Book book;

  const AddBook(this.book);

  @override
  List<Object?> get props => [book];
}

class ClearBooks extends BookEvent {
  const ClearBooks();
}
