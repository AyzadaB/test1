import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test1/features/data/models/character_model.dart';
import 'package:test1/features/logic/cubit/character_cubit.dart';
import 'package:test1/features/logic/cubit/character_state.dart';
import 'package:test1/features/presentation/pages/add_character_page.dart';
import 'package:test1/features/presentation/pages/edit_character_page.dart';

class CharacterListPage extends StatefulWidget {
  const CharacterListPage({super.key});

  @override
  CharacterListPageState createState() => CharacterListPageState();
}

class CharacterListPageState extends State<CharacterListPage> {
  @override
  void initState() {
    super.initState();
    // Загружаем персонажей из Hive через Cubit
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CharacterCubit>().loadCharacters();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CharacterCubit, CharacterState>(
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                children: [
                  Expanded(
                    child: state.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : state.characters.isEmpty
                        ? const Center(child: Text('No characters yet'))
                        : ListView.builder(
                            itemCount: state.characters.length,
                            itemBuilder: (context, index) {
                              final character = state.characters[index];
                              return ListTile(
                                leading: IconButton(
                                  onPressed: () async {
                                    final updatedCharacter =
                                        await Navigator.push<CharacterModel>(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                EditCharactersPage(
                                                  character: character,
                                                  index: index,
                                                ),
                                          ),
                                        );
                                    if (!mounted) return;
                                    if (updatedCharacter != null) {
                                      context
                                          .read<CharacterCubit>()
                                          .updateCharacters(
                                            index,
                                            updatedCharacter,
                                          );
                                    }
                                  },
                                  icon: Icon(Icons.edit, color: Colors.blue),
                                ),
                                title: Text(character.name),
                                subtitle: Text(character.age.toString()),
                                trailing: IconButton(
                                  onPressed: () {
                                    context
                                        .read<CharacterCubit>()
                                        .deleteCharacters(index);
                                  },
                                  icon: Icon(Icons.delete, color: Colors.red),
                                ),
                              );
                            },
                          ),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final newCharacter = await Navigator.push<CharacterModel>(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddCharactersPage(),
                        ),
                      );

                      if (!mounted) return;
                      if (newCharacter != null) {
                        context.read<CharacterCubit>().addCharacters(
                          newCharacter,
                        );
                      }
                    },

                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(170, 50),
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.black,
                    ),
                    child: Text("Add character"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
