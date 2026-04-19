import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/enums/task_status.dart';
import '../../../domain/enums/task_priority.dart';
import '../../../domain/enums/disclosure_level.dart';
import '../../providers/auth/auth_providers.dart';
import '../../providers/task/task_providers.dart';

class TaskFormPage extends ConsumerStatefulWidget {
  const TaskFormPage({super.key, this.taskId});
  final String? taskId;

  @override
  ConsumerState<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends ConsumerState<TaskFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _projectIdController = TextEditingController(text: 'default');
  final _estimatedHoursController = TextEditingController();

  TaskStatus _status = TaskStatus.todo;
  TaskPriority _priority = TaskPriority.medium;
  DisclosureLevel _disclosure = DisclosureLevel.private;
  DateTime? _dueDate;
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _projectIdController.dispose();
    _estimatedHoursController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final user = ref.read(currentUserProvider).valueOrNull;
    if (user == null) return;

    final now = DateTime.now();
    final task = Task(
      id: widget.taskId ?? const Uuid().v4(),
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      projectId: _projectIdController.text.trim(),
      ownerId: user.id,
      status: _status,
      priority: _priority,
      disclosureLevel: _disclosure,
      visibleToManagerIds: const [],
      tags: const [],
      createdAt: now,
      updatedAt: now,
      dueDate: _dueDate,
      estimatedHours: double.tryParse(_estimatedHoursController.text),
    );

    final notifier = ref.read(taskFormNotifierProvider.notifier);
    if (widget.taskId == null) {
      await notifier.createTask(task);
    } else {
      await notifier.updateTask(task);
    }

    if (mounted) context.pop();
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.taskId == null ? 'タスク作成' : 'タスク編集'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'タイトル *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? '必須項目です' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descController,
                    decoration: const InputDecoration(
                      labelText: '詳細',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<TaskStatus>(
                          value: _status,
                          decoration: const InputDecoration(
                            labelText: 'ステータス',
                            border: OutlineInputBorder(),
                          ),
                          items: TaskStatus.values
                              .map((s) => DropdownMenuItem(
                                    value: s,
                                    child: Text(s.label),
                                  ))
                              .toList(),
                          onChanged: (v) => setState(() => _status = v!),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<TaskPriority>(
                          value: _priority,
                          decoration: const InputDecoration(
                            labelText: '優先度',
                            border: OutlineInputBorder(),
                          ),
                          items: TaskPriority.values.reversed
                              .map((p) => DropdownMenuItem(
                                    value: p,
                                    child: Text(p.label),
                                  ))
                              .toList(),
                          onChanged: (v) => setState(() => _priority = v!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<DisclosureLevel>(
                    value: _disclosure,
                    decoration: const InputDecoration(
                      labelText: '公開設定',
                      border: OutlineInputBorder(),
                    ),
                    items: DisclosureLevel.values
                        .map((d) => DropdownMenuItem(
                              value: d,
                              child: Text(d.label),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() => _disclosure = v!),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: _pickDueDate,
                                icon: const Icon(Icons.calendar_today),
                                label: Text(
                                  _dueDate == null
                                      ? '期日を設定'
                                      : '${_dueDate!.year}/${_dueDate!.month}/${_dueDate!.day}',
                                ),
                              ),
                            ),
                            if (_dueDate != null)
                              IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () =>
                                    setState(() => _dueDate = null),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _estimatedHoursController,
                          decoration: const InputDecoration(
                            labelText: '見積もり工数（時間）',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton(
                  onPressed: _isLoading ? null : _save,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          widget.taskId == null ? 'タスクを作成する' : '変更を保存する',
                          style: const TextStyle(fontSize: 16),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
