import 'dart:async';
import 'package:flutter/material.dart';

class XoGame extends StatefulWidget {
  static const String routeName = "XoGame";

  const XoGame({super.key});

  @override
  State<XoGame> createState() => _XoGameState();
}

class _XoGameState extends State<XoGame> {
  Timer? _timer;
  int _start = 0;
  // Game state
  final List<String> _board = List.filled(9, '');
  String _currentPlayer = 'X';
  bool _gameOver = false;
  int _moves = 0;

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (Timer timer) {
      setState(() {
        _start++;
      });
    });
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // زرار الفيجما
  Widget xoButton({
    required VoidCallback onTap,
    required int index,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
          border: Border.all(
            color: Color(0xff1BA8F3), // الأزرق السماوي
            width: 6,
          ),
        ),
        child: Center(
          child: _board[index] == ''
              ? const SizedBox.shrink()
              : Image.asset(
                  _board[index] == 'X'
                      ? 'assets/images/x.png'
                      : 'assets/images/o.png',
                  width: 70,
                  height: 70,
                  fit: BoxFit.contain,
                ),
        ),
      ),
    );
  }

  void _handleTap(int index) {
    if (_board[index] != '' || _gameOver) return;
    setState(() {
      _board[index] = _currentPlayer;
      _moves++;
    });

    final winner = _checkWinner();
    if (winner != null) {
      _gameOver = true;
      _timer?.cancel();
      _showEndDialog('$winner wins!');
      return;
    }

    if (_moves == 9) {
      _gameOver = true;
      _timer?.cancel();
      _showEndDialog('Draw');
      return;
    }

    setState(() {
      _currentPlayer = _currentPlayer == 'X' ? 'O' : 'X';
    });
  }

  String? _checkWinner() {
    const wins = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (final combo in wins) {
      final a = combo[0], b = combo[1], c = combo[2];
      if (_board[a] != '' && _board[a] == _board[b] && _board[a] == _board[c]) {
        return _board[a];
      }
    }
    return null;
  }

  void _showEndDialog(String title) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(title),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _resetGame();
            },
            child: const Text('Play Again'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _resetGame() {
    setState(() {
      for (var i = 0; i < _board.length; i++) {
        _board[i] = '';
      }
      _currentPlayer = 'X';
      _gameOver = false;
      _moves = 0;
      _start = 0;
    });
    _timer?.cancel();
    startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/images/bg.png",
          fit: BoxFit.cover,
          height: double.infinity,
          width: double.infinity,
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                children: [
                  // التايمر
                  Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(44),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 25),
                      child: Text(
                        "$_start",
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // عنوان الدور
                  Text(
                    "Player $_currentPlayer’s Turn",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // شبكة XO
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                                Expanded(child: xoButton(onTap: () => _handleTap(0), index: 0)),
                                Expanded(child: xoButton(onTap: () => _handleTap(1), index: 1)),
                                Expanded(child: xoButton(onTap: () => _handleTap(2), index: 2)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                                Expanded(child: xoButton(onTap: () => _handleTap(3), index: 3)),
                                Expanded(child: xoButton(onTap: () => _handleTap(4), index: 4)),
                                Expanded(child: xoButton(onTap: () => _handleTap(5), index: 5)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                                Expanded(child: xoButton(onTap: () => _handleTap(6), index: 6)),
                                Expanded(child: xoButton(onTap: () => _handleTap(7), index: 7)),
                                Expanded(child: xoButton(onTap: () => _handleTap(8), index: 8)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
