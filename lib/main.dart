import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'src/core/config/app_config.dart';
import 'src/core/routes/app_routes.dart';
import 'src/core/routes/route_names.dart';
import 'src/data/repositories/book_repository.dart';
import 'src/domain/repositories/book_repository_interface.dart';
import 'src/presentation/bloc/book_bloc.dart';
import 'src/presentation/bloc/book_event.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<BookRepositoryInterface>(
      create: (context) => BookRepository(),
      child: BlocProvider(
        create: (context) => BookBloc(
          context.read<BookRepositoryInterface>(),
        )..add(const LoadBooks()),
        child: MaterialApp(
          title: AppConfig.appName,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.blue,
          ),
          initialRoute: RouteNames.home,
          onGenerateRoute: AppRoutes.generateRoute,
        ),
      ),
    );
  }
}
