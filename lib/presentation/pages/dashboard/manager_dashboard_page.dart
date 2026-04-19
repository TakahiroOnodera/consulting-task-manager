import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/enums/task_priority.dart';
import '../../../domain/enums/task_status.dart';
import '../../providers/dashboard/dashboard_providers.dart';

class ManagerDashboardPage extends ConsumerWidget {
  const ManagerDashboardPage({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokenAsync = ref.watch(dashboardTokenProvider(token));

    return Scaffold(
      appBar: AppBar(
        title: const Text('上長ダッシュボード'),
        automaticallyImplyLeading: false,
      ),
      body: tokenAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('エラー: $e')),
        data: (dashboardToken) {
          if (dashboardToken == null) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.link_off, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('このURLは無効または期限切れです'),
                ],
              ),
            );
          }
          return _DashboardContent(ownerId: dashboardToken.ownerId);
        },
      ),
    );
  }
}

class _DashboardContent extends ConsumerWidget {
  const _DashboardContent({required this.ownerId});

  final String ownerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(dashboardTasksProvider(ownerId));

    return tasksAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('エラー: $e')),
      data: (tasks) {
        if (tasks.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.task_outlined, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text('公開されているタスクがありません'),
              ],
            ),
          );
        }

        final grouped = <TaskStatus, List<Task>>{};
        for (final status in TaskStatus.values) {
          final items = tasks.where((t) => t.status == status).toList();
          if (items.isNotEmpty) grouped[status] = items;
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final entry in grouped.entries) ...[
              _StatusHeader(status: entry.key),
              const SizedBox(height: 8),
              for (final task in entry.value) _DashboardTaskCard(task: task),
              const SizedBox(height: 16),
            ],
          ],
        );
      },
    );
  }
}

class _StatusHeader extends StatelessWidget {
  const _StatusHeader({required this.status});

  final TaskStatus status;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (status) {
      TaskStatus.todo => (Icons.radio_button_unchecked, Colors.grey),
      TaskStatus.inProgress => (Icons.timelapse, Colors.blue),
      TaskStatus.done => (Icons.check_circle, Colors.green),
      TaskStatus.blocked => (Icons.block, Colors.red),
    };

    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(
          status.label,
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(color: color, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _DashboardTaskCard extends StatelessWidget {
  const _DashboardTaskCard({required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final priorityColor = switch (task.priority) {
      TaskPriority.low => Colors.grey,
      TaskPriority.medium => Colors.blue,
      TaskPriority.high => Colors.orange,
      TaskPriority.critical => Colors.red,
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: priorityColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: priorityColor.withOpacity(0.4)),
                  ),
                  child: Text(
                    task.priority.label,
                    style: TextStyle(fontSize: 11, color: priorityColor),
                  ),
                ),
              ],
            ),
            if (task.description.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                task.description,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (task.dueDate != null) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 12, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    '期日: ${task.dueDate!.year}/${task.dueDate!.month}/${task.dueDate!.day}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  if (task.estimatedHours != null) ...[
                    const SizedBox(width: 12),
                    const Icon(Icons.schedule, size: 12, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      '${task.estimatedHours}h',
                      style:
                          const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
