import '../../domain/entities/task.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/disclosure_level.dart';

class ClaudePromptBuilder {
  static const _reportSystemPrompt = '''
あなたはITコンサルタントの業務週次レポートを作成するアシスタントです。
日本のビジネス文化に即した、簡潔で専門的なレポートをMarkdown形式で作成してください。
''';

  static const _extractSystemPrompt = '''
あなたはITコンサルタント向けの議事録からタスクを抽出するアシスタントです。
必ず指定されたJSON形式のみで出力してください。JSON以外のテキストは一切含めないでください。
''';

  static String buildWeeklyReportPrompt({
    required DateTime weekStart,
    required DateTime weekEnd,
    required List<Task> tasks,
  }) {
    final visibleTasks = tasks
        .where((t) => t.disclosureLevel != DisclosureLevel.private)
        .toList();

    final completed = visibleTasks
        .where((t) => t.status == TaskStatus.done)
        .map((t) =>
            '- [${t.priority.label}] ${t.title}'
            '${t.actualHours != null ? ' (${t.actualHours}h)' : ''}')
        .join('\n');

    final inProgress = visibleTasks
        .where((t) => t.status == TaskStatus.inProgress)
        .map((t) =>
            '- ${t.title}'
            '${t.dueDate != null ? ' (期日: ${_formatDate(t.dueDate!)})' : ''}')
        .join('\n');

    final blocked = visibleTasks
        .where((t) => t.status == TaskStatus.blocked)
        .map((t) => '- ${t.title}: ${t.description}')
        .join('\n');

    return '''
## 対象期間
${_formatDate(weekStart)} 〜 ${_formatDate(weekEnd)}

## 完了タスク
${completed.isEmpty ? '（なし）' : completed}

## 進行中タスク
${inProgress.isEmpty ? '（なし）' : inProgress}

## ブロック中タスク
${blocked.isEmpty ? '（なし）' : blocked}

## 指示
上記の情報から、以下のセクションを含む週次レポートを作成してください：
1. 今週のサマリー（3文以内）
2. 完了事項（箇条書き）
3. 来週の予定（優先度高いもの上位3件）
4. リスク・課題（あれば）
''';
  }

  static String buildExtractTasksPrompt({
    required String minutesText,
    required String projectName,
    required String userName,
  }) {
    return '''
以下の議事録テキストからアクションアイテム・タスクを抽出してください。

## 議事録
$minutesText

## コンテキスト
プロジェクト名: $projectName
担当者: $userName

## 出力形式（JSON）
{
  "tasks": [
    {
      "title": "タスクタイトル（20文字以内）",
      "description": "詳細説明",
      "priority": "low|medium|high|critical",
      "estimated_hours": null,
      "due_date_hint": "YYYY-MM-DD or null",
      "confidence": 0.0
    }
  ],
  "summary": "議事録の要約（2文以内）"
}
''';
  }

  static String _formatDate(DateTime d) => '${d.year}/${d.month}/${d.day}';

  String get reportSystemPrompt => _reportSystemPrompt;
  String get extractSystemPrompt => _extractSystemPrompt;
}
