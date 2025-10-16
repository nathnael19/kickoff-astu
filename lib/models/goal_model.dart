class GoalModel {
  final int id;
  final int matchId;
  final int playerId;
  final int assistId;
  final int minute;
  final bool isOwnGoal;
  final DateTime createdAt;

  GoalModel({
    required this.id,
    required this.matchId,
    required this.playerId,
    required this.assistId,
    required this.minute,
    required this.isOwnGoal,
    required this.createdAt,
  });

  factory GoalModel.fromJson(Map<String, dynamic> json) => GoalModel(
    id: json['id'],
    matchId: json['match_id'],
    playerId: json['player_id'],
    assistId: json['assist_id'],
    minute: json['minute'],
    isOwnGoal: json['is_own_goal'],
    createdAt: json['created_at'],
  );
}
