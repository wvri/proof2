import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../models/goal.dart';
import 'step_screen.dart';

class GoalPlanScreen extends StatelessWidget {
  final Goal goal;
  const GoalPlanScreen({super.key, required this.goal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(goal.title, style: const TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Общий прогресс', style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: goal.progress / 100,
                      minHeight: 10,
                      backgroundColor: AppColors.border,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text('${goal.progress}%', style: const TextStyle(color: AppColors.muted)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            _SectionCard(
              number: 1,
              title: 'Теория',
              subtitle: '0 / 2 шагов',
              onOpenStep: (stepTitle) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => StepScreen(goal: goal, stepTitle: stepTitle)),
                );
              },
              steps: const ['Шаг 1: Теория', 'Шаг 2: Теория'],
            ),
            const SizedBox(height: 14),

            _SectionCard(
              number: 2,
              title: 'Практика',
              subtitle: '0 / 2 шагов',
              onOpenStep: (stepTitle) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => StepScreen(goal: goal, stepTitle: stepTitle)),
                );
              },
              steps: const ['Шаг 1: Практика', 'Шаг 2: Практика'],
            ),
            const SizedBox(height: 14),

            _SectionCard(
              number: 3,
              title: 'Проверка',
              subtitle: '0 / 1 шагов',
              onOpenStep: (stepTitle) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => StepScreen(goal: goal, stepTitle: stepTitle)),
                );
              },
              steps: const ['Шаг: Мини-проверка'],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final int number;
  final String title;
  final String subtitle;
  final List<String> steps;
  final void Function(String stepTitle) onOpenStep;

  const _SectionCard({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.steps,
    required this.onOpenStep,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text('$number', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const Spacer(),
              Text(subtitle, style: const TextStyle(color: AppColors.muted)),
            ],
          ),
          const SizedBox(height: 12),
          ...steps.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => onOpenStep(s),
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
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.play_arrow_rounded, color: AppColors.primary, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(s, style: const TextStyle(fontWeight: FontWeight.w700)),
                        ),
                        const Icon(Icons.chevron_right_rounded, color: AppColors.primary),
                      ],
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}