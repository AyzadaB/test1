import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test1/features/data/models/character_model.dart';
import 'package:test1/features/data/repositories/character_repository.dart';
import 'package:test1/features/data/sources/character_local_source.dart';
import 'package:test1/features/logic/cubit/character_cubit.dart';
import 'package:test1/features/presentation/pages/character_list_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(CharacterModelAdapter());
  await Hive.openBox<CharacterModel>('charactersBox');

  // создаём репозиторий и источник данных
  final localSource = CharacterLocalSource();
  final repository = CharacterRepository(localSource);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final CharacterRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CharacterCubit(repository),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const CharacterListPage(),
      ),
    );
  }
}

//В этой архитектуре:

//Hive работает только в LocalSource.

//Cubit вызывает методы репозитория (add/update/delete/load).

//UI слушает Cubit через BlocBuilder и не знает, что данные хранятся в Hive.

//Можно легко заменить Hive на API или другой источник данных, не меняя UI.
