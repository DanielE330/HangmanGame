# 🎪 HangmanGame (viselitsa)

> Классическая игра «Виселица» на Flutter — с поддержкой нескольких игроков и подсчётом очков.

---

## ✨ Возможности

- 👥 Настройка игроков перед стартом (`player_setup_screen`)
- ✍️ Ввод загаданного слова (`word_input_screen`)
- 🎮 Экран игры с отрисовкой виселицы (`game_screen`, `hangman_widget`)
- 🏆 Экран результатов и таблица очков (`results_screen`, `player_score_display`)

## 📂 Структура

```
lib/
├── models/
│   ├── player.dart       # модель игрока
│   └── game_state.dart   # состояние игры
├── screens/
│   ├── player_setup_screen.dart
│   ├── word_input_screen.dart
│   ├── game_screen.dart
│   └── results_screen.dart
└── widgets/
    ├── hangman_widget.dart
    └── player_score_display.dart
```

## 🏃 Запуск

```bash
flutter pub get
flutter run
```

Кроссплатформенно: iOS, Android, Web, Windows, Linux, macOS.
