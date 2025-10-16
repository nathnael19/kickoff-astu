import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTeamCard extends StatefulWidget {
  final String logoUrl;
  final String teamName;
  final String teamDepartment;
  final VoidCallback onTap;
  const MyTeamCard({
    super.key,
    required this.logoUrl,
    required this.teamName,
    required this.teamDepartment,
    required this.onTap,
  });

  @override
  State<MyTeamCard> createState() => _MyTeamCardState();
}

class _MyTeamCardState extends State<MyTeamCard> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height / 7, child: Image.network(widget.logoUrl)),
            SizedBox(height: 5),
            Text(
              widget.teamName,
              style: GoogleFonts.montserrat(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              widget.teamDepartment,
              style: GoogleFonts.rubik(
                fontSize: 16,
                color: Colors.white70,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
