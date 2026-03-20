import 'dart:math';
import 'package:flutter/material.dart';
import '../app_theme.dart';

class TapBubblesGame extends StatefulWidget {
  const TapBubblesGame({super.key});

  @override
  State<TapBubblesGame> createState() => _TapBubblesGameState();
}

class _TapBubblesGameState extends State<TapBubblesGame> {
  final rnd = Random();
  int score = 0;
  List<_Bubble> bubbles = [];

  @override
  void initState() {
    super.initState();
    _spawn();
  }

  void _spawn() {
    bubbles = List.generate(10, (i) {
      return _Bubble(
        id: i,
        x: rnd.nextDouble(),
        y: rnd.nextDouble(),
        size: 40 + rnd.nextInt(40).toDouble(),
      );
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tap Bubbles', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          Center(child: Text('Score: $score  ', style: const TextStyle(color: AppColors.muted))),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, c) {
          return Stack(
            children: [
              for (final b in bubbles)
                Positioned(
                  left: (c.maxWidth - b.size) * b.x,
                  top: (c.maxHeight - b.size) * b.y,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        bubbles.removeWhere((x) => x.id == b.id);
                        score += 1;
                        if (bubbles.isEmpty) _spawn();
                      });
                    },
                    child: Container(
                      width: b.size,
                      height: b.size,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.18),
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                    ),
                  ),
                ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => setState(() => score = 0),
                        child: const Text('Сбросить'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _spawn,
                        child: const Text('Новые пузыри'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Bubble {
  final int id;
  final double x;
  final double y;
  final double size;
  _Bubble({required this.id, required this.x, required this.y, required this.size});
}