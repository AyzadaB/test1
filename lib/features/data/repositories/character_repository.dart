import 'package:test1/features/data/models/character_model.dart';
import 'package:test1/features/data/sources/character_local_source.dart';

class CharacterRepository {
  final CharacterLocalSource localSource;
  CharacterRepository(this.localSource);

  List<CharacterModel> getAllCharacters() {
    return localSource.getAllCharacters();
  }

  Future<void> addCharacter(CharacterModel character) async =>
      localSource.addCharacter(character);

  Future<void> updateCharacter(
    int index,
    CharacterModel updatedCharacter,
  ) async => localSource.updateCharacter(index, updatedCharacter);

  Future<void> deleteCharacter(int index) async =>
      localSource.deleteCharacter(index);
}

//Repository — это слой между источником данных и Cubit/UI.

//Он не знает деталей, как хранится информация.

//Он может комбинировать несколько источников данных: например, Hive + API.

//UI/Cubit работают только с репозиторием, а не с Hive напрямую.
//Если UI работал бы напрямую с LocalSource, пришлось бы менять весь UI, когда добавляется серверный слой.

//  С Repository UI не меняется, мы просто меняем реализацию Repository.
