class AppConfig {
  static const String appName = 'Book List App';
  static const String appVersion = '1.0.0';
  
  // Default book data for demonstration
  static const String defaultBookTitle = 'The Catcher in the Rye';
  static const String defaultBookAuthor = 'J.D. Salinger';
  
  // Animation durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  
  // API delays (for simulation)
  static const Duration apiDelay = Duration(milliseconds: 100);
}
