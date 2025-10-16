class PlayerModel {
  final int id;
  final int teamId;
  final String fullname;
  final String position;
  final int number;
  final int goals;
  final int assists;
  final int yellowCards;
  final int redCards;
  final String photoUrl;
  final DateTime createdAt;

  PlayerModel({
    required this.id,
    required this.teamId,
    required this.fullname,
    required this.position,
    required this.number,
    required this.goals,
    required this.assists,
    required this.yellowCards,
    required this.redCards,
    required this.photoUrl,
    required this.createdAt,
  });

  factory PlayerModel.fromJson(Map<String, dynamic> json) => PlayerModel(
    id: json['id'],
    teamId: json['team_id'],
    fullname: json['fullname'],
    position: json['position'],
    number: json['number'],
    goals: json['goals'],
    assists: json['assists'],
    yellowCards: json['yellow_cards'],
    redCards: json['red_cards'],
    photoUrl: json['photo_url'],
    createdAt: json['created_at'],
  );
}
