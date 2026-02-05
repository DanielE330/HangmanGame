import 'package:flutter/material.dart';
import '../models/player.dart';
import 'word_input_screen.dart';

class PlayerSetupScreen extends StatefulWidget {
  const PlayerSetupScreen({super.key});

  @override
  State<PlayerSetupScreen> createState() => _PlayerSetupScreenState();
}

class _PlayerSetupScreenState extends State<PlayerSetupScreen> {
  final List<TextEditingController> _controllers = [];
  final List<Player> _players = [];
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Начинаем с 2 игроков
    _addPlayerField();
    _addPlayerField();
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addPlayerField() {
    setState(() {
      _controllers.add(TextEditingController());
    });
  }

  void _startGame() {
    if (_formKey.currentState!.validate()) {
      _players.clear();
      for (var controller in _controllers) {
        if (controller.text.isNotEmpty) {
          _players.add(Player(name: controller.text));
        }
      }

      if (_players.length >= 2) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => WordInputScreen(
              players: _players,
              currentWordMasterIndex: 0,
            ),
          ),
        );
      }
    }
  }

  void _removePlayerField(int index) {
    if (_controllers.length > 2) {
      setState(() {
        _controllers.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройка игроков'),
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const Text(
                'Добавьте игроков (2-11)',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: _controllers.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _controllers[index],
                              decoration: InputDecoration(
                                labelText: 'Игрок ${index + 1}',
                                border: const OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Введите имя';
                                }
                                return null;
                              },
                            ),
                          ),
                          if (_controllers.length > 2)
                            IconButton(
                              onPressed: () => _removePlayerField(index),
                              icon: const Icon(Icons.remove_circle, color: Colors.red),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              if (_controllers.length < 11)
                ElevatedButton.icon(
                  onPressed: _addPlayerField,
                  icon: const Icon(Icons.person_add),
                  label: const Text('Добавить игрока'),
                ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _startGame,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'Начать игру',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}