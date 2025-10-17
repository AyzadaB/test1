import 'package:bloc/bloc.dart';
import 'package:test1/features/data/models/character_model.dart';
import 'package:test1/features/data/repositories/character_repository.dart';
import 'package:test1/features/logic/cubit/character_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CharacterCubit extends Cubit<CharacterState> {
  final CharacterRepository repository;

  CharacterCubit(this.repository)
    : super(CharacterState.initial()); //начальное состояние

  //Получает список всех персонажей из repository.
  //Создаёт новое состояние через copyWith, чтобы UI обновился с новым списком.
  //emit — ключевой метод Cubit, который вызывает перерисовку UI с новым состоянием.
  void loadCharacters() {
    final characters = repository.getAllCharacters();
    emit(state.copyWith(characters: characters));
  }

  //Сначала добавляет нового персонажа через репозиторий.
  //Потом вызывает loadCharacters(), чтобы обновить список в состоянии и показать новый персонаж в UI.
  //Метод async/await нужен, потому что добавление может быть асинхронным (Hive или сервер).
  Future<void> addCharacters(CharacterModel character) async {
    await repository.addCharacter(character);
    loadCharacters();
  }

  //Обновляет персонажа по индексу через репозиторий.
  //После обновления снова вызывается loadCharacters(), чтобы обновить состояние Cubit и UI.
  Future<void> updateCharacters(int index, CharacterModel updated) async {
    await repository.updateCharacter(index, updated);
    loadCharacters();
  }

  //Удаляет персонажа по индексу.
  //Потом обновляет состояние через loadCharacters().
  Future<void> deleteCharacters(int index) async {
    await repository.deleteCharacter(index);
    loadCharacters();
  }
}
