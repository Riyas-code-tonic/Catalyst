import 'package:freezed_annotation/freezed_annotation.dart';

part 'quests_progress.freezed.dart';
part 'quests_progress.g.dart';

@freezed
abstract class QuestProgress with _$QuestProgress {
  const factory QuestProgress({
    required String id,
    required String userId,
    required String questId,
    @Default('not_started') String status, // 'not_started', 'in_progress', 'completed'
    @Default(0) int xpEarned,
    DateTime? completedAt,
  }) = _QuestProgress;

  factory QuestProgress.fromJson(Map<String, dynamic> json) =>
      _$QuestProgressFromJson(json);
}