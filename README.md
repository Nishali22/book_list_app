# 📚 Book List App

A Flutter application that displays a list of books with their titles and authors, built using Clean Architecture principles and BLoC pattern for state management.

## 🎯 Features

- **Book List Display**: Shows books with titles and authors in beautiful Material Design 3 cards
- **Floating Action Button**: Adds new books to the list with hardcoded titles and authors
- **Clean Architecture**: Well-structured code following domain-driven design principles
- **State Management**: Uses BLoC pattern for efficient state management
- **Material Design**: Modern UI with Material Design 3 components
- **Responsive Design**: Works on multiple platforms (Android, iOS, Web, Desktop)

## 📱 Screenshots

*[Screenshot will be added here after running the app]*

## 🏗️ Architecture

The app follows Clean Architecture principles with the following structure:

```
lib/
├── main.dart
└── src/
    ├── core/
    │   ├── config/
    │   │   └── app_config.dart
    │   ├── routes/
    │   │   ├── app_routes.dart
    │   │   └── route_names.dart
    │   └── utils/
    │       └── navigation_helper.dart
    ├── data/
    │   └── repositories/
    │       └── book_repository.dart
    ├── domain/
    │   ├── models/
    │   │   └── book.dart
    │   └── repositories/
    │       └── book_repository_interface.dart
    └── presentation/
        ├── bloc/
        │   ├── book_bloc.dart
        │   ├── book_event.dart
        │   └── book_state.dart
        ├── pages/
        │   └── book_list_page.dart
        └── widgets/
            └── book_list_item.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (version 3.7.2 or higher)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/book_list_app.git
   cd book_list_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📋 Assignment Requirements

This app fulfills all the assignment requirements:

- ✅ **Book Model Class**: Includes `title` and `author` properties
- ✅ **BookList Widget**: Displays a list of `Book` objects
- ✅ **List Item Display**: Each item shows both title and author clearly
- ✅ **Floating Action Button**: Adds new books with hardcoded titles and authors
- ✅ **Material Design Widgets**: Uses Flutter's Material Design components
- ✅ **StatefulWidget**: Uses BLoC for state management (advanced approach)
- ✅ **ListView.builder**: Efficiently displays the list of books

## 🎨 Hardcoded Books

The FAB adds one of these three hardcoded books randomly:

1. **"The Hobbit"** by J.R.R. Tolkien
2. **"Crime and Punishment"** by Fyodor Dostoevsky
3. **"The Alchemist"** by Paulo Coelho

## 🛠️ Technologies Used

- **Flutter**: UI framework
- **Dart**: Programming language
- **flutter_bloc**: State management
- **equatable**: Value equality comparisons
- **Material Design 3**: UI components

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  flutter_bloc: ^8.1.4
  equatable: ^2.0.5
```

## 🧪 Testing

Run tests with:
```bash
flutter test
```

## 📄 License

This project is created for educational purposes as part of a Flutter assignment.

## 👨‍💻 Author

[Your Name]

## 📞 Contact

- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

---

**Note**: This app is built with Clean Architecture principles and follows Flutter best practices for maintainable and scalable code.
