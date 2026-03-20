import 'package:flutter/material.dart';
import '../app_state.dart';
import '../app_theme.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AppState.of(context);
    final goals = store.goals;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Прогресс', style: TextStyle(fontWeight: FontWeight.w800)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: goals.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final g = goals[i];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(g.title, style: const TextStyle(fontWeight: FontWeight.w800))),
                    Text('${g.progress}%', style: const TextStyle(color: AppColors.muted)),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: g.progress / 100,
                    minHeight: 10,
                    backgroundColor: AppColors.border,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(g.isDone ? '✅ Цель закрыта' : 'В процессе', style: const TextStyle(color: AppColors.muted)),
                    const Spacer(),
                    OutlinedButton(
                      onPressed: g.isDone ? null : () => store.markDone(g.id),
                      child: const Text('Закрыть цель'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}