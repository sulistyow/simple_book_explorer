import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'business_logic/bloc/book_bloc.dart';
import 'data/providers/book_api_provider.dart';
import 'data/repositories/book_repository.dart';
import 'presentation/screens/book_list_screen.dart';

void main() {
  final http.Client httpClient = http.Client();
  final BookApiProvider apiProvider = BookApiProvider(client: httpClient);
  final BookRepository repository = BookRepository(apiProvider: apiProvider);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final BookRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repository,
      child: MaterialApp(
        title: 'Simple Book Explorer',
        theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
        home: BlocProvider(
          create: (context) => BookBloc(repository: repository),
          child: const BookListScreen(),
        ),
      ),
    );
  }
}
