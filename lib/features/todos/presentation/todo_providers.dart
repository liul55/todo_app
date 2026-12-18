import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models.dart';

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => [];

  /// New items go at the top of the list.
  void add(String title, String description) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
    );
    state = [todo, ...state];
  }

  void toggle(String id) {
    state = [
      for (final t in state)
        if (t.id == id) t.copyWith(isCompleted: !t.isCompleted) else t,
    ];
  }

  void edit(String id, String title, String description) {
    state = [
      for (final t in state)
        if (t.id == id) t.copyWith(title: title, description: description) else t,
    ];
  }

  void delete(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}

final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(
  TodoNotifier.new,
);

/// Finds one to-do by id (null if it doesn't exist).
final todoByIdProvider = Provider.family<Todo?, String>((ref, id) {
  final todos = ref.watch(todoProvider);
  for (final t in todos) {
    if (t.id == id) return t;
  }
  return null;
});