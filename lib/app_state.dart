import 'package:flutter/material.dart';
import 'stores/goals_store.dart';

class AppState extends InheritedNotifier<GoalsStore> {
  const AppState({
    super.key,
    required GoalsStore store,
    required Widget child,
  }) : super(notifier: store, child: child);

  static GoalsStore of(BuildContext context) {
    final AppState? result = context.dependOnInheritedWidgetOfExactType<AppState>();
    assert(result != null, 'AppState not found in context');
    return result!.notifier!;
  }
}