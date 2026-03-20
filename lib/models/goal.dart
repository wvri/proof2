class Goal {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  int progress; // 0..100
  bool isDone;

  Goal({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    this.progress = 0,
    this.isDone = false,
  });
}