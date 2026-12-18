import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'todo_providers.dart';

class TodoDetailScreen extends ConsumerWidget {
  const TodoDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todo = ref.watch(todoByIdProvider(id));

    if (todo == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: const Center(child: Text('To-do not found.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit',
            onPressed: () => context.push('/todo/$id/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: 'Delete',
            onPressed: () {
              ref.read(todoProvider.notifier).delete(id);
              context.pop();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              todo.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    decoration:
                        todo.isCompleted ? TextDecoration.lineThrough : null,
                  ),
            ),
            const SizedBox(height: 8),
            Chip(
              label: Text(todo.isCompleted ? 'Completed' : 'Not completed'),
            ),
            const SizedBox(height: 16),
            Text(
              todo.description.isEmpty
                  ? 'No description provided.'
                  : todo.description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () =>
                    ref.read(todoProvider.notifier).toggle(todo.id),
                icon: Icon(todo.isCompleted ? Icons.undo : Icons.check),
                label: Text(
                  todo.isCompleted ? 'Mark as not completed' : 'Mark as completed',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}