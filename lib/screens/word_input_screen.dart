import 'package:flutter/material.dart';
import '../models/player.dart';
import 'game_screen.dart';

class WordInputScreen extends StatefulWidget {
  final List<Player> players;
  final int currentWordMasterIndex;

  const WordInputScreen({
    super.key,
    required this.players,
    required this.currentWordMasterIndex,
  });

  @override
  State<WordInputScreen> createState() => _WordInputScreenState();
}

class _WordInputScreenState extends State<WordInputScreen> {
  final _wordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _wordController.dispose();
    super.dispose();
  }

  void _submitWord() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => GameScreen(
            players: widget.players,
            currentWord: _wordController.text,
            currentWordMasterIndex: widget.currentWordMasterIndex,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final player = widget.players[widget.currentWordMasterIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Загадывание слова'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Игрок ${player.name}, загадайте слово',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              'Слово должно содержать от 3 до 12 букв',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _wordController,
                decoration: const InputDecoration(
                  labelText: 'Слово',
                  border: OutlineInputBorder(),
                  hintText: 'Введите слово',
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, letterSpacing: 2),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите слово';
                  }
                  if (value.length < 3 || value.length > 12) {
                    return 'Слово должно быть от 3 до 12 букв';
                  }
                  if (!RegExp(r'^[а-яА-ЯёЁ]+$').hasMatch(value)) {
                    return 'Используйте только русские буквы';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _submitWord,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
              ),
              child: const Text(
                'Начать раунд',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}