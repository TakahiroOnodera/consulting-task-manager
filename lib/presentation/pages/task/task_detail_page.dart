import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/enums/task_status.dart';
import '../../../domain/enums/disclosure_level.dart';
import '../../providers/task/task_providers.dart';

class TaskDetailPage extends ConsumerWidget {
  const TaskDetailPage({super.key, required this.taskId});
  final String taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allTasksAsync = ref.watch(allTasksProvider);

    return allTasksAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text('エラー: $e')),
      ),
      data: (tasks) {
        final task = tasks.cast<Task?>().firstWhere(
              (t) => t?.id == taskId,
              orElse: () => null,
            );
        if (task == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('タスクが見つかりません')),
          );
        }
        return _TaskDetailContent(task: task);
      },
    );
  }
}

class _TaskDetailContent extends ConsumerWidget {
  const _TaskDetailContent({required this.task});
  final Task task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('タスク詳細'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => context.push('/tasks/${task.id}/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _confirmDelete(context, ref),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(task.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              Chip(label: Text(task.status.label)),
              Chip(label: Text(task.priority.label)),
              Chip(label: Text(task.disclosureLevel.label)),
            ],
          ),
          if (task.description.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('詳細', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 4),
            Text(task.description),
          ],
          const Divider(height: 32),
          _InfoRow('期日',
              task.dueDate != null ? _formatDate(task.dueDate!) : '未設定'),
          _InfoRow('見積工数',
              task.estimatedHours != null ? '${task.estimatedHours}h' : '未設定'),
          _InfoRow('実績工数',
              task.actualHours != null ? '${task.actualHours}h' : '未入力'),
          _InfoRow('更新日', _formatDate(task.updatedAt)),
          const SizedBox(height: 24),
          _QuickStatusUpdate(task: task),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('タスクを削除'),
        content: const Text('このタスクを削除しますか？この操作は元に戻せません。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('削除'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(taskFormNotifierProvider.notifier).deleteTask(task.id);
      if (context.mounted) context.go('/tasks');
    }
  }

  String _formatDate(DateTime d) => '${d.year}/${d.month}/${d.day}';
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(label,
                style: const TextStyle(color: Colors.grey, fontSize: 13)),
          ),
          Text(value),
        ],
      ),
    );
  }
}

class _QuickStatusUpdate extends ConsumerWidget {
  const _QuickStatusUpdate({required this.task});
  final Task task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('ステータスを変更', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: TaskStatus.values.map((s) {
            final isSelected = task.status == s;
            return ChoiceChip(
              label: Text(s.label),
              selected: isSelected,
              onSelected: isSelected
                  ? null
                  : (_) async {
                      final updated = task.copyWith(
                        status: s,
                        updatedAt: DateTime.now(),
                      );
                      await ref
                          .read(taskFormNotifierProvider.notifier)
                          .updateTask(updated);
                    },
            );
          }).toList(),
        ),
      ],
    );
  }
}
