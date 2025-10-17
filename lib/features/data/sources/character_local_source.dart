import 'package:hive/hive.dart';
import 'package:test1/features/data/models/character_model.dart';

class CharacterLocalSource {
  final Box<CharacterModel> _charactersBox = Hive.box<CharacterModel>(
    'charactersBox',
  );

  List<CharacterModel> getAllCharacters() {
    return _charactersBox.values.toList();
  }

  Future<void> addCharacter(CharacterModel character) async {
    await _charactersBox.add(character);
  }

  Future<void> updateCharacter(
    int index,
    CharacterModel updateCharacter,
  ) async {
    await _charactersBox.putAt(index, updateCharacter);
  }

  Future<void> deleteCharacter(int index) async {
    await _charactersBox.deleteAt(index);
  }
}


//LocalSource — это слой, который знает только про конкретное хранилище данных (Hive, SharedPreferences, SQLite и т.д.).

//Он работает напрямую с Hive: открывает боксы, добавляет, удаляет, обновляет.

//Не знает ничего про UI или Cubit.

//Его задача: быть чистым источником данных, инкапсулировать детали хранения.