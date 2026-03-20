import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../app_state.dart';
import '../models/goal.dart';

class CreateGoalScreen extends StatefulWidget {
  const CreateGoalScreen({super.key});

  @override
  State<CreateGoalScreen> createState() => _CreateGoalScreenState();
}

class _CreateGoalScreenState extends State<CreateGoalScreen> {
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  int selected = 0;
  final categories = const ['IT & Технологии', 'Языки', 'Бизнес', 'Творчество', 'Здоровье', 'Другое'];

  @override
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = AppState.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Создать цель', style: TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Название цели', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(hintText: 'Например: Изучить английский'),
              ),
              const SizedBox(height: 14),

              const Text('Описание (опционально)', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(hintText: 'Чего вы хотите достичь?'),
              ),
              const SizedBox(height: 16),

              const Text('Категория', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(categories.length, (i) {
                  final isSelected = i == selected;
                  return GestureDetector(
                    onTap: () => setState(() => selected = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
                      ),
                      child: Text(
                        categories[i],
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.text,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Text(
                  'После создания цели мы сформируем план: шаги, материалы и мини-проверки.',
                  style: TextStyle(color: AppColors.muted),
                ),
              ),

              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final title = titleCtrl.text.trim();
                    if (title.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Введите название цели')),
                      );
                      return;
                    }

                    final goal = Goal(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: title,
                      subtitle: descCtrl.text.trim().isEmpty ? 'План будет сформирован автоматически' : descCtrl.text.trim(),
                      category: categories[selected],
                      progress: 0,
                    );

                    store.addGoal(goal);
                    Navigator.pop(context);
                  },
                  child: const Text('Создать цель и получить план'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}