import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kickoffastu/screens/teams/components/team_card.dart';
import 'package:kickoffastu/screens/teams/team_detail.dart';

class TournamentPage extends StatefulWidget {
  const TournamentPage({super.key});

  @override
  State<TournamentPage> createState() => _TournamentPageState();
}

class _TournamentPageState extends State<TournamentPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xff101a22),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "All Tournaments",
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
                  itemCount: 5,
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TeamDetail(teamId: 1),
                          ),
                        );
                      },
                      child: MyTeamCard(
                        onTap: () {},
                        logoUrl:
                            "https://toppng.com/public/uploads/preview/liverpool-escudo-png-liverpool-fc-11563230032asey2vfwyy.png",
                        teamDepartment: "Software Engineering",
                        teamName: "Tournament ${index + 1}",
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
