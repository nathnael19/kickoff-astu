class ScoreModel {
  final int id;
  final int matchId;
  final int homeScore;
  final int awayScore;
  final int winnerTeamId;
  final String status;
  final DateTime createdAt;

  ScoreModel({
    required this.id,
    required this.matchId,
    required this.homeScore,
    required this.awayScore,
    required this.winnerTeamId,
    required this.status,
    required this.createdAt,
  });

  factory ScoreModel.fromJson(Map<String, dynamic> json) => ScoreModel(
    id: json['id'],
    matchId: json['match_id'],
    homeScore: json['home_score'],
    awayScore: json['away_score'],
    winnerTeamId: json['winner_team_id'],
    status: json['status'],
    createdAt: json['created_at'],
  );
}
