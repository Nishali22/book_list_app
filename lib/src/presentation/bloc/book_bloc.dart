import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/book_repository_interface.dart';
import 'book_event.dart';
import 'book_state.dart';

class BookBloc extends Bloc<BookEvent, BookState> {
  final BookRepositoryInterface _bookRepository;

  BookBloc(this._bookRepository) : super(const BookInitial()) {
    on<LoadBooks>(_onLoadBooks);
    on<AddBook>(_onAddBook);
    on<ClearBooks>(_onClearBooks);
  }

  Future<void> _onLoadBooks(LoadBooks event, Emitter<BookState> emit) async {
    emit(const BookLoading());
    try {
      final books = await _bookRepository.getBooks();
      emit(BookLoaded(books));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }

  Future<void> _onAddBook(AddBook event, Emitter<BookState> emit) async {
    try {
      await _bookRepository.addBook(event.book);
      final books = await _bookRepository.getBooks();
      emit(BookLoaded(books));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }

  Future<void> _onClearBooks(ClearBooks event, Emitter<BookState> emit) async {
    try {
      await _bookRepository.clearBooks();
      emit(const BookLoaded([]));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }
}
