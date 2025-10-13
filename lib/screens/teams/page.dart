import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kickoffastu/screens/teams/components/team_card.dart';

class TeamPage extends StatefulWidget {
  const TeamPage({super.key});

  @override
  State<TeamPage> createState() => _TeamPageState();
}

class _TeamPageState extends State<TeamPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff101a22),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "All Teams",
              style: GoogleFonts.montserrat(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            // Use Expanded here to fill remaining space OR wrap GridView in SizedBox
            Expanded(
              child: GridView.builder(
                itemCount: 8,
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  return MyTeamCard(
                    logoUrl:
                        "https://toppng.com/public/uploads/preview/liverpool-escudo-png-liverpool-fc-11563230032asey2vfwyy.png",
                    teamDepartment: "Software Engineering",
                    teamName: "Team ${index + 1}",
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
