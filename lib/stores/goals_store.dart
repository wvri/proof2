import 'package:flutter/foundation.dart';
import '../models/goal.dart';

class GoalsStore extends ChangeNotifier {
  final List<Goal> _goals = [
    Goal(
      id: '1',
      title: 'Изучение программирования',
      subtitle: 'Стать Junior Frontend разработчиком',
      category: 'IT & Технологии',
      progress: 35,
    ),
    Goal(
      id: '2',
      title: 'Английский язык B2',
      subtitle: 'Достичь уровня Upper-Intermediate',
      category: 'Языки',
      progress: 60,
    ),
  ];

  List<Goal> get goals => List.unmodifiable(_goals);

  void addGoal(Goal goal) {
    _goals.insert(0, goal);
    notifyListeners();
  }

  void updateProgress(String goalId, int newProgress) {
    final g = _goals.firstWhere((x) => x.id == goalId);
    g.progress = newProgress.clamp(0, 100);
    if (g.progress == 100) g.isDone = true;
    notifyListeners();
  }

  void markDone(String goalId) {
    final g = _goals.firstWhere((x) => x.id == goalId);
    g.isDone = true;
    g.progress = 100;
    notifyListeners();
  }
}