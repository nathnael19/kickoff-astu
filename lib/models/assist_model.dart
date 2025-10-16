class AssistModel {
  final int id;
  final int playerId;

  AssistModel({required this.id, required this.playerId});

  factory AssistModel.fromJson(Map<String, dynamic> json) =>
      AssistModel(id: json['id'], playerId: json['player_id']);
}
