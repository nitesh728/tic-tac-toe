
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GameBoard extends StatelessWidget {
  final List<String> board;
  final Function(int) onTap;
  final List<int> winningCells;

  const GameBoard({
    super.key,
    required this.board,
    required this.onTap,
    required this.winningCells,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 9,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final value = board[index];
          final isWinner = winningCells.contains(index);
          final color = value == 'X'
              ? AppTheme.cyan
              : AppTheme.pink;

          return GestureDetector(
            onTap: () => onTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              decoration: BoxDecoration(
                color: isWinner
                    ? color.withValues(alpha: 0.22)
                    : AppTheme.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isWinner ? color : Colors.white10,
                  width: isWinner ? 2 : 1,
                ),
              ),
              child: Center(
                child: AnimatedScale(
                  scale: value.isEmpty ? 0.7 : 1,
                  duration: const Duration(milliseconds: 180),
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: color,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
