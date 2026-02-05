import 'player.dart';

class GameState {
  List<Player> players = [];
  String currentWord = '';
  List<String> guessedLetters = [];
  List<String> wrongLetters = [];
  int maxAttempts = 6;
  int currentGuesserIndex = 1;
  int currentWordMasterIndex = 0;
  bool gameStarted = false;
  bool roundActive = false;

  int get remainingAttempts => maxAttempts - wrongLetters.length;

  bool get isGameOver => remainingAttempts <= 0 || isWordGuessed;

  bool get isWordGuessed {
    if (currentWord.isEmpty) return false;
    for (int i = 0; i < currentWord.length; i++) {
      if (!guessedLetters.contains(currentWord[i].toLowerCase())) {
        return false;
      }
    }
    return true;
  }

  String get maskedWord {
    if (currentWord.isEmpty) return '';
    String result = '';
    for (int i = 0; i < currentWord.length; i++) {
      String letter = currentWord[i].toLowerCase();
      if (guessedLetters.contains(letter)) {
        result += '$letter ';
      } else {
        result += '_ ';
      }
    }
    return result.trim();
  }

  void resetRound() {
    guessedLetters.clear();
    wrongLetters.clear();
    currentGuesserIndex = (currentWordMasterIndex + 1) % players.length;
  }

  void nextWordMaster() {
    currentWordMasterIndex = (currentWordMasterIndex + 1) % players.length;
    resetRound();
  }

  bool guessLetter(String letter) {
    letter = letter.toLowerCase();

    if (guessedLetters.contains(letter) || wrongLetters.contains(letter)) {
      return false;
    }

    if (currentWord.toLowerCase().contains(letter)) {
      guessedLetters.add(letter);
      return true;
    } else {
      wrongLetters.add(letter);
      currentGuesserIndex = (currentGuesserIndex + 1) % players.length;
      if (currentGuesserIndex == currentWordMasterIndex) {
        currentGuesserIndex = (currentGuesserIndex + 1) % players.length;
      }
      return false;
    }
  }

  void awardPoint(int playerIndex) {
    players[playerIndex].score++;
  }

  void resetGame() {
    for (var player in players) {
      player.score = 0;
    }
    currentWord = '';
    guessedLetters.clear();
    wrongLetters.clear();
    currentWordMasterIndex = 0;
    currentGuesserIndex = 1;
    gameStarted = false;
    roundActive = false;
  }
}