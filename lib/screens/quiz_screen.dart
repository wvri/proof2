import 'package:flutter/material.dart';
import '../app_state.dart';
import '../app_theme.dart';
import '../models/goal.dart';

class QuizScreen extends StatefulWidget {
  final Goal goal;
  const QuizScreen({super.key, required this.goal});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int selected = -1;
  bool done = false;

  @override
  Widget build(BuildContext context) {
    final store = AppState.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мини-проверка', style: TextStyle(fontWeight: FontWeight.w800)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Вопрос', style: TextStyle(fontWeight: FontWeight.w800)),
                  SizedBox(height: 8),
                  Text('Что лучше всего описывает цель?'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _opt(0, 'Просто желание без плана'),
            _opt(1, 'Конкретный результат со сроком и шагами'),
            _opt(2, 'Случайная задача'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: done
                    ? null
                    : () {
                        if (selected == 1) {
                          setState(() => done = true);
                          store.updateProgress(widget.goal.id, widget.goal.progress + 15);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Верно! +15%')),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Неверно. Попробуй ещё')),
                          );
                        }
                      },
                child: const Text('Ответить'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _opt(int i, String text) {
    final isSel = selected == i;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: done ? null : () => setState(() => selected = i),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isSel ? AppColors.primary : AppColors.border),
          ),
          child: Row(
            children: [
              Icon(isSel ? Icons.radio_button_checked : Icons.radio_button_off, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(child: Text(text)),
            ],
          ),
        ),
      ),
    );
  }
}