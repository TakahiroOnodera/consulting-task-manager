import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../application/services/claude_prompt_builder.dart';
import '../../../core/errors/app_exception.dart';
import '../../../infrastructure/datasources/claude/claude_api_datasource.dart';
import '../task/task_providers.dart';

final claudeDatasourceProvider = Provider<ClaudeApiDatasource>((ref) {
  return ClaudeApiDatasource();
});

final promptBuilderProvider = Provider<ClaudePromptBuilder>((ref) {
  return ClaudePromptBuilder();
});

class WeeklyReportState {
  const WeeklyReportState({
    this.content = '',
    this.isGenerating = false,
    this.error,
  });

  final String content;
  final bool isGenerating;
  final String? error;

  WeeklyReportState copyWith({
    String? content,
    bool? isGenerating,
    String? error,
  }) {
    return WeeklyReportState(
      content: content ?? this.content,
      isGenerating: isGenerating ?? this.isGenerating,
      error: error,
    );
  }
}

class WeeklyReportNotifier extends Notifier<WeeklyReportState> {
  @override
  WeeklyReportState build() => const WeeklyReportState();

  Future<void> generate() async {
    final tasks = ref.read(allTasksProvider).valueOrNull ?? [];
    if (tasks.isEmpty) {
      state = state.copyWith(
        error: 'タスクがありません。先にタスクを作成してください。',
      );
      return;
    }

    state = state.copyWith(isGenerating: true, content: '', error: null);

    try {
      final now = DateTime.now();
      final weekStart = now.subtract(Duration(days: now.weekday - 1));
      final weekEnd = weekStart.add(const Duration(days: 6));

      final builder = ref.read(promptBuilderProvider);
      final prompt = ClaudePromptBuilder.buildWeeklyReportPrompt(
        weekStart: weekStart,
        weekEnd: weekEnd,
        tasks: tasks,
      );

      final claude = ref.read(claudeDatasourceProvider);
      final content = await claude.complete(
        builder.reportSystemPrompt,
        prompt,
      );

      state = state.copyWith(content: content, isGenerating: false);
    } on ClaudeApiException catch (e) {
      state = state.copyWith(isGenerating: false, error: e.message);
    } catch (e) {
      state = state.copyWith(isGenerating: false, error: e.toString());
    }
  }

  void clear() => state = const WeeklyReportState();
}

final weeklyReportProvider =
    NotifierProvider<WeeklyReportNotifier, WeeklyReportState>(
  WeeklyReportNotifier.new,
);
