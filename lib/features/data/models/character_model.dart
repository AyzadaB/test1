import 'package:hive/hive.dart';

part 'character_model.g.dart'; // это для генерации адаптера

@HiveType(typeId: 0)
class CharacterModel {
  CharacterModel({required this.name, required this.age});

  @HiveField(0)
  final String name;

  @HiveField(1)
  final int age;
}
