import 'package:flutter/material.dart';
import '../app_theme.dart';
import 'tap_bubbles_game.dart';

class RelaxScreen extends StatelessWidget {
  const RelaxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final games = [
      ('Tap Bubbles', Icons.bubble_chart_rounded, () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const TapBubblesGame()));
      }),
      ('Змейка (скоро)', Icons.grid_4x4_rounded, () {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Скоро добавим змейку')));
      }),
      ('Block Blast (скоро)', Icons.view_module_rounded, () {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Скоро добавим блоки')));
      }),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Успокоиться', style: TextStyle(fontWeight: FontWeight.w800)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: games.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final (name, icon, onTap) = games[i];
          return InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.w700))),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.primary),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}