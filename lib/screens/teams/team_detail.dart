import 'package:flutter/material.dart';

class TeamDetail extends StatefulWidget {
  final int teamId;
  const TeamDetail({super.key, required this.teamId});

  @override
  State<TeamDetail> createState() => _TeamDetailState();
}

class _TeamDetailState extends State<TeamDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar());
  }
}
