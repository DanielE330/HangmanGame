import 'package:flutter/material.dart';
import '../models/player.dart';
import 'player_setup_screen.dart';

class ResultsScreen extends StatelessWidget {
  final List<Player> players;

  const ResultsScreen({super.key, required this.players});

  List<Player> get _sortedPlayers {
    final sorted = List<Player>.from(players);
    sorted.sort((a, b) => b.score.compareTo(a.score));
    return sorted;
  }

  List<Player> get _winners {
    if (_sortedPlayers.isEmpty) return [];
    final maxScore = _sortedPlayers.first.score;
    return _sortedPlayers.where((p) => p.score == maxScore).toList();
  }

  @override
  Widget build(BuildContext context) {
    final winners = _winners;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Результаты игры'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Игра окончена!',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 30),

            if (winners.length == 1)
              Text(
                'Победитель: ${winners.first.name}',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              )
            else
              Column(
                children: [
                  const Text(
                    'Ничья! Победители:',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  Text(
                    winners.map((w) => w.name).join(', '),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 40),

            const Text(
              'Итоговые результаты:',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: _sortedPlayers.length,
                itemBuilder: (context, index) {
                  final player = _sortedPlayers[index];
                  final isWinner = winners.contains(player);

                  return Card(
                    color: isWinner ? Colors.green[50] : null,
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text('${index + 1}'),
                      ),
                      title: Text(
                        player.name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: isWinner ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      trailing: Text(
                        '${player.score} очков',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PlayerSetupScreen(),
                  ),
                      (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blue,
              ),
              child: const Text(
                'Начать заново',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}