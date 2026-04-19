import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/disclosure_level.dart';

part 'weekly_report.freezed.dart';

@freezed
class WeeklyReport with _$WeeklyReport {
  const factory WeeklyReport({
    required String id,
    required String ownerId,
    required DateTime weekStart,
    required DateTime weekEnd,
    required String generatedContent,
    required List<String> includedTaskIds,
    required DisclosureLevel disclosureLevel,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? sharedToken,
    @Default(false) bool isGenerating,
  }) = _WeeklyReport;
}
