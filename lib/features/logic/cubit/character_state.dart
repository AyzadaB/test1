import 'package:test1/features/data/models/character_model.dart';
import 'package:equatable/equatable.dart';

class CharacterState extends Equatable {
  final List<CharacterModel> characters;
  final bool isLoading;

  CharacterState({required this.characters, required this.isLoading});

  // начальное состояние
  factory CharacterState.initial() {
    return CharacterState(characters: [], isLoading: false);
  }

  //Позволяет создать новое состояние на основе старого, изменив только нужные поля.
  CharacterState copyWith({List<CharacterModel>? characters, bool? isLoading}) {
    return CharacterState(
      characters: characters ?? this.characters,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  //Equatable использует props для сравнения объектов.
  //Если значения в props одинаковы, Cubit считает, что состояние не изменилось, и UI не перерисовывается.
  @override
  List<Object> get props => [characters, isLoading];
}


//characters — это список персонажей, который мы показываем в UI.

//isLoading — флаг, показывающий, загружаются ли данные (например, когда мы обращаемся к Hive или API).

//Класс наследуется от Equatable, чтобы можно было сравнивать состояния по значению, а не по ссылке.

//Без Equatable Flutter/Cubit не сможет понять, изменилось ли состояние, и может лишний раз не перерисовать UI.//