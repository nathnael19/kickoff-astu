class TeamModel {
  final int id;
  final int tournamentId;
  final String name;
  final String department;
  final String logoUrl;
  final int played;
  final int won;
  final int lost;
  final int drawn;
  final int gf;
  final int ga;
  final int gd;
  final int points;
  final DateTime createdAt;

  TeamModel({
    required this.id,
    required this.tournamentId,
    required this.name,
    required this.department,
    required this.logoUrl,
    required this.played,
    required this.won,
    required this.lost,
    required this.drawn,
    required this.gf,
    required this.ga,
    required this.gd,
    required this.points,
    required this.createdAt,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) => TeamModel(
    id: json['id'],
    tournamentId: json['tournament_is'],
    name: json['name'],
    department: json['department'],
    logoUrl: json['logo_url'],
    played: json['played'],
    won: json['won'],
    lost: json['lost'],
    drawn: json['drawn'],
    gf: json['gf'],
    ga: json['ga'],
    gd: json['gd'],
    points: json['points'],
    createdAt: json['created_at'],
  );
}
