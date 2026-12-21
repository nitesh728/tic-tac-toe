
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/game_board.dart';
import '../widgets/score_card.dart';
import '../widgets/banner_ad_widget.dart';

import 'about_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> board = List.filled(9, '');
  bool xTurn = true;
  bool gameOver = false;

  int xScore = 0;
  int oScore = 0;
  int draws = 0;

  String status = "X's Turn";
  List<int> winningCells = [];

  final List<List<int>> winningPatterns = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  void playMove(int index) {
    if (board[index].isNotEmpty || gameOver) return;

    setState(() {
      board[index] = xTurn ? 'X' : 'O';

      for (final pattern in winningPatterns) {
        if (board[pattern[0]].isNotEmpty &&
            board[pattern[0]] == board[pattern[1]] &&
            board[pattern[1]] == board[pattern[2]]) {
          gameOver = true;
          winningCells = pattern;

          if (xTurn) {
            xScore++;
            status = 'X Wins!';
          } else {
            oScore++;
            status = 'O Wins!';
          }

          return;
        }
      }

      if (!board.contains('')) {
        gameOver = true;
        draws++;
        status = "It's a Draw!";
        return;
      }

      xTurn = !xTurn;
      status = xTurn ? "X's Turn" : "O's Turn";
    });
  }

  void newGame() {
    setState(() {
      board = List.filled(9, '');
      xTurn = true;
      gameOver = false;
      winningCells = [];
      status = "X's Turn";
    });
  }

  void resetScores() {
    setState(() {
      xScore = 0;
      oScore = 0;
      draws = 0;

      board = List.filled(9, '');
      xTurn = true;
      gameOver = false;
      winningCells = [];
      status = "X's Turn";
    });
  }

  void openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SettingsScreen(),
      ),
    );
  }

  void openAbout() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AboutScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TIC TAC TOE',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,

        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: openSettings,
          ),

          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: openAbout,
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 12),

              const Text(
                'BATTLE OF MINDS',
                style: TextStyle(
                  color: AppTheme.primary,
                  letterSpacing: 3,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                status,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: ScoreCard(
                      title: 'PLAYER X',
                      score: xScore,
                      color: AppTheme.cyan,
                      active: !gameOver && xTurn,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ScoreCard(
                      title: 'DRAWS',
                      score: draws,
                      color: Colors.amber,
                      active: false,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ScoreCard(
                      title: 'PLAYER O',
                      score: oScore,
                      color: AppTheme.pink,
                      active: !gameOver && !xTurn,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              GameBoard(
                board: board,
                onTap: playMove,
                winningCells: winningCells,
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: newGame,
                  icon: const Icon(Icons.refresh),
                  label: const Text(
                    'NEW GAME',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              TextButton(
                onPressed: resetScores,
                child: const Text(
                  'RESET ALL SCORES',
                  style: TextStyle(
                    color: Colors.white54,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: const BannerAdWidget(),
    );
  }
}
