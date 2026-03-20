import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../app_state.dart';
import '../models/goal.dart';
import 'quiz_screen.dart';

class StepScreen extends StatelessWidget {
  final Goal goal;
  final String stepTitle;

  const StepScreen({
    super.key,
    required this.goal,
    required this.stepTitle,
  });

  @override
  Widget build(BuildContext context) {
    final store = AppState.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          stepTitle,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ===== МАТЕРИАЛЫ =====
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Материалы',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 12),
                ],
              ),
            ),

            const SizedBox(height: 10),

            const _MaterialTile(
              title: 'Упражнение 1',
              subtitle: 'Нажмите для открытия',
            ),
            const SizedBox(height: 10),
            const _MaterialTile(
              title: 'Упражнение 2',
              subtitle: 'Нажмите для открытия',
            ),

            const SizedBox(height: 16),

            // ===== РЕКОМЕНДАЦИИ =====
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Рекомендации',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 8),
                  Text('• Пройди материалы'),
                  Text('• Сделай мини-проверку'),
                  Text('• Отметь шаг выполненным'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ===== КНОПКА ПРОВЕРКИ =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => QuizScreen(goal: goal),
                    ),
                  );
                },
                child: const Text('Пройти мини-проверку'),
              ),
            ),

            const SizedBox(height: 10),

            // ===== ОТМЕТИТЬ ВЫПОЛНЕННЫМ =====
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  store.updateProgress(goal.id, goal.progress + 10);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Шаг выполнен (+10%)'),
                    ),
                  );
                },
                child: const Text('Отметить шаг выполненным (+10%)'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MaterialTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _MaterialTile({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title (демо)')),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.link, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            ),
            const Icon(Icons.open_in_new_rounded,
                color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}