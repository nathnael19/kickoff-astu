class TournamentModel {
  final int id;
  final int year;
  final String name;
  final String description;
  final String status;
  final DateTime createdAt;

  TournamentModel({
    required this.id,
    required this.year,
    required this.name,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  factory TournamentModel.fromJson(Map<String, dynamic> json) =>
      TournamentModel(
        id: json['id'],
        year: json['year'],
        name: json['name'],
        description: json['description'],
        status: json['status'],
        createdAt: json['created_at'],
      );
}
