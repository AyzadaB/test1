import 'package:flutter/material.dart';
import 'package:test1/features/data/models/character_model.dart';

class EditCharactersPage extends StatefulWidget {
  final CharacterModel character;
  final int index;

  const EditCharactersPage({
    super.key,
    required this.character,
    required this.index,
  });

  @override
  AddCharactersPageState createState() => AddCharactersPageState();
}

class AddCharactersPageState extends State<EditCharactersPage> {
  late TextEditingController nameController;
  late TextEditingController ageController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.character.name);
    ageController = TextEditingController(
      text: widget.character.age.toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  label: Text("Name"),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 50),
              TextFormField(
                controller: ageController,
                decoration: InputDecoration(
                  label: Text("Age"),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 50),
              ElevatedButton(
                onPressed: () {
                  final name = nameController.text;
                  final age = int.tryParse(ageController.text) ?? 0;

                  if (name.isNotEmpty && age > 0) {
                    // Возвращаем нового персонажа на предыдущую страницу
                    Navigator.pop(
                      context,
                      CharacterModel(name: name, age: age),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(170, 50),
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.black,
                ),
                child: Text("Edit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
