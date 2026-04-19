import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/enums/task_status.dart';
import '../../../domain/enums/task_priority.dart';
import '../../../domain/enums/disclosure_level.dart';
import '../../providers/auth/auth_providers.dart';
import '../../providers/dashboard/dashboard_providers.dart';
import '../../providers/task/task_providers.dart';

class TaskListPage extends ConsumerWidget {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredAsync = ref.watch(filteredTasksProvider);
    final filter = ref.watch(taskFilterProvider);
    final user = ref.watch(currentUserProvider).valueOrNull;

    return Scaffold(
      body: Column(
        children: [
          _FilterBar(filter: filter),
          Expanded(
            child: filteredAsync.when(
              data: (tasks) => tasks.isEmpty
                  ? const Center(child: Text('タスクがありません'))
                  : ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) =>
                          _TaskCard(task: tasks[index]),
                    ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: SelectableText('エラー: $e'),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Theme(
        data: Theme.of(context).copyWith(
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            sizeConstraints: BoxConstraints.tightFor(width: 65, height: 65),
            iconSize: 28,
          ),
        ),
        child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'new',
            onPressed: () => context.push('/tasks/new'),
            tooltip: '新規作成',
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            heroTag: 'share',
            tooltip: 'URLを共有',
            onPressed: user == null
                ? null
                : () async {
                    try {
                      final url = await ref
                          .read(shareUrlNotifierProvider.notifier)
                          .generateShareUrl(user.id);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('URLをコピーしました:\n$url'),
                            duration: const Duration(seconds: 4),
                          ),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('エラー: $e')),
                        );
                      }
                    }
                  },
            child: const Icon(Icons.link),
          ),
        ],
        ),
      ),
    );
  }
}

class _FilterBar extends ConsumerWidget {
  const _FilterBar({required this.filter});
  final TaskFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(taskFilterProvider.notifier);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: DropdownButtonFormField<TaskStatus?>(
              value: filter.status,
              decoration: const InputDecoration(
                labelText: 'ステータス',
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('すべて')),
                ...TaskStatus.values.map(
                  (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                ),
              ],
              onChanged: notifier.setStatus,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: DropdownButtonFormField<TaskPriority?>(
              value: filter.priority,
              decoration: const InputDecoration(
                labelText: '優先度',
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('すべて')),
                ...TaskPriority.values.reversed.map(
                  (p) => DropdownMenuItem(value: p, child: Text(p.label)),
                ),
              ],
              onChanged: notifier.setPriority,
            ),
          ),
          if (filter.status != null || filter.priority != null)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: notifier.clearAll,
              tooltip: 'フィルターをクリア',
            ),
        ],
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.task});
  final Task task;

  @override
  Widget build(BuildContext context) {
    final isOverdue = task.dueDate != null &&
        task.dueDate!.isBefore(DateTime.now()) &&
        task.status != TaskStatus.done;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        onTap: () => context.push('/tasks/${task.id}'),
        leading: _StatusIcon(status: task.status),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.status == TaskStatus.done
                ? TextDecoration.lineThrough
                : null,
          ),
        ),
        subtitle: Row(
          children: [
            _PriorityChip(priority: task.priority),
            const SizedBox(width: 4),
            _DisclosureIcon(level: task.disclosureLevel),
            if (task.dueDate != null) ...[
              const SizedBox(width: 4),
              Text(
                '期日: ${_formatDate(task.dueDate!)}',
                style: TextStyle(
                  color: isOverdue ? Colors.red : null,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

  String _formatDate(DateTime date) =>
      '${date.month}/${date.day}';
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.status});
  final TaskStatus status;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (status) {
      TaskStatus.todo => (Icons.radio_button_unchecked, Colors.grey),
      TaskStatus.inProgress => (Icons.timelapse, Colors.blue),
      TaskStatus.done => (Icons.check_circle, Colors.green),
      TaskStatus.blocked => (Icons.block, Colors.red),
    };
    return Icon(icon, color: color);
  }
}

class _PriorityChip extends StatelessWidget {
  const _PriorityChip({required this.priority});
  final TaskPriority priority;

  @override
  Widget build(BuildContext context) {
    final color = switch (priority) {
      TaskPriority.low => Colors.grey,
      TaskPriority.medium => Colors.blue,
      TaskPriority.high => Colors.orange,
      TaskPriority.critical => Colors.red,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(
        priority.label,
        style: TextStyle(fontSize: 11, color: color),
      ),
    );
  }
}

class _DisclosureIcon extends StatelessWidget {
  const _DisclosureIcon({required this.level});
  final DisclosureLevel level;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (level) {
      DisclosureLevel.private => (Icons.lock_outline, Colors.grey),
      DisclosureLevel.managerVisible => (Icons.supervisor_account, Colors.blue),
      DisclosureLevel.public => (Icons.people, Colors.green),
    };
    return Icon(icon, size: 14, color: color);
  }
}
