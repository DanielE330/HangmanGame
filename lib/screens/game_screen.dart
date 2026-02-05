import 'package:flutter/material.dart';
import '../models/player.dart';
import '../widgets/hangman_widget.dart';
import '../widgets/player_score_display.dart';
import 'word_input_screen.dart';
import 'results_screen.dart';

class GameScreen extends StatefulWidget {
  final List<Player> players;
  final String currentWord;
  final int currentWordMasterIndex;

  const GameScreen({
    super.key,
    required this.players,
    required this.currentWord,
    required this.currentWordMasterIndex,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<String> _guessedLetters;
  late List<String> _wrongLetters;
  late int _currentGuesserIndex;
  final int _maxAttempts = 6;
  bool _gameOver = false;

  @override
  void initState() {
    super.initState();
    _guessedLetters = [];
    _wrongLetters = [];
    //первым угадывает следующий игрок после загадавшего
    _currentGuesserIndex = (widget.currentWordMasterIndex + 1) % widget.players.length;
  }

  int get _remainingAttempts => _maxAttempts - _wrongLetters.length;

  bool get _isWordGuessed {
    for (int i = 0; i < widget.currentWord.length; i++) {
      String letter = widget.currentWord[i].toLowerCase();
      if (!_guessedLetters.contains(letter)) {
        return false;
      }
    }
    return true;
  }

  String get _maskedWord {
    String result = '';
    for (int i = 0; i < widget.currentWord.length; i++) {
      String letter = widget.currentWord[i].toLowerCase();
      if (_guessedLetters.contains(letter)) {
        result += '$letter ';
      } else {
        result += '_ ';
      }
    }
    return result.trim();
  }

  void _guessLetter(String letter) {
    if (_gameOver ||
        _guessedLetters.contains(letter) ||
        _wrongLetters.contains(letter)) {
      return;
    }

    setState(() {
      letter = letter.toLowerCase();

      if (widget.currentWord.toLowerCase().contains(letter)) {
        _guessedLetters.add(letter);

        if (_isWordGuessed) {
          _gameOver = true;
          widget.players[_currentGuesserIndex].score++;
          _showRoundResultDialog(winnerIndex: _currentGuesserIndex);
        }
      } else {
        _wrongLetters.add(letter);

        // Переход к следующему угадывающему
        _currentGuesserIndex = (_currentGuesserIndex + 1) % widget.players.length;
        // Пропускаем загадавшего
        if (_currentGuesserIndex == widget.currentWordMasterIndex) {
          _currentGuesserIndex = (_currentGuesserIndex + 1) % widget.players.length;
        }

        if (_remainingAttempts <= 0) {
          _gameOver = true;
          widget.players[widget.currentWordMasterIndex].score++;
          _showRoundResultDialog(winnerIndex: widget.currentWordMasterIndex);
        }
      }
    });
  }

  void _showRoundResultDialog({required int winnerIndex}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Раунд окончен!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_isWordGuessed
                ? 'Слово угадано!'
                : 'Попытки закончились!'),
            const SizedBox(height: 10),
            Text('Слово: ${widget.currentWord}'),
            const SizedBox(height: 10),
            Text('Победитель раунда: ${widget.players[winnerIndex].name}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _nextRound();
            },
            child: const Text('Далее'),
          ),
        ],
      ),
    );
  }

  void _nextRound() {
    int nextWordMasterIndex = (widget.currentWordMasterIndex + 1) % widget.players.length;

    if (nextWordMasterIndex == 0) {
      // Круг завершен, показываем результаты
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultsScreen(players: widget.players),
        ),
      );
    } else {
      // Переходим к следующему игроку
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => WordInputScreen(
            players: widget.players,
            currentWordMasterIndex: nextWordMasterIndex,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Виселица'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Ошибок: ${_wrongLetters.length}/$_maxAttempts',
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          PlayerScoreDisplay(players: widget.players),

          const SizedBox(height: 20),

          HangmanWidget(
            wrongAttempts: _wrongLetters.length,
            maxAttempts: _maxAttempts,
          ),

          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              _maskedWord,
              style: const TextStyle(
                fontSize: 36,
                letterSpacing: 5,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Сейчас угадывает: ${widget.players[_currentGuesserIndex].name}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),

          if (_wrongLetters.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Ошибочные буквы: ${_wrongLetters.join(', ')}',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.red,
                ),
              ),
            ),

          if (_guessedLetters.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Угаданные буквы: ${_guessedLetters.join(', ')}',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.green,
                ),
              ),
            ),

          const SizedBox(height: 30),

          Expanded(
            child: _buildKeyboard(),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyboard() {
    const List<String> letters = [
      'а', 'б', 'в', 'г', 'д', 'е', 'ё', 'ж', 'з', 'и',
      'й', 'к', 'л', 'м', 'н', 'о', 'п', 'р', 'с', 'т',
      'у', 'ф', 'х', 'ц', 'ч', 'ш', 'щ', 'ъ', 'ы', 'ь',
      'э', 'ю', 'я'
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 11,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemCount: letters.length,
      itemBuilder: (context, index) {
        final letter = letters[index];
        final isGuessed = _guessedLetters.contains(letter);
        final isWrong = _wrongLetters.contains(letter);
        final isUsed = isGuessed || isWrong;

        return ElevatedButton(
          onPressed: _gameOver || isUsed ? null : () => _guessLetter(letter),
          style: ElevatedButton.styleFrom(
            backgroundColor: isGuessed
                ? Colors.green
                : isWrong
                ? Colors.red
                : Colors.blue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            letter.toUpperCase(),
            style: const TextStyle(fontSize: 20),
          ),
        );
      },
    );
  }
}