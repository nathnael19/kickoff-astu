class MatchModel {
  final int id;
  final int tournamentId;
  final int homeTeamId;
  final int awayTeamId;
  final DateTime date;
  final String location;
  final String round;
  final String status;
  final DateTime createdAt;

  MatchModel({
    required this.id,
    required this.tournamentId,
    required this.homeTeamId,
    required this.awayTeamId,
    required this.date,
    required this.location,
    required this.round,
    required this.status,
    required this.createdAt,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) => MatchModel(
    id: json['id'],
    tournamentId: json['tournament_id'],
    homeTeamId: json['home_team_id'],
    awayTeamId: json['away_team_id'],
    date: json['date'],
    location: json['location'],
    round: json['round'],
    status: json['status'],
    createdAt: json['created_at'],
  );
}
