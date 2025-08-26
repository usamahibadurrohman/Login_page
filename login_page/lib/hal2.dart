import 'package:flutter/material.dart';
import 'dart:math';
// import 'coba.dart';

// template untuk judul
const TextStyle sectionTitleStyle = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  color: Color.fromARGB(255, 0, 188, 212),
  fontStyle: FontStyle.italic,
);

// apa yang diminta hal ini (dari hal lain)
class SecondPage extends StatelessWidget {
  final String textUsername;
  final String textPassword;

  SecondPage({
    super.key,
    required this.textUsername,
    required this.textPassword,
  });

  // list pilihan untuk sapaan
  final List<String> greetings = [
    "Hai",
    "Selamat Datang",
    "Apa Kabar",
    "Halo",
    "Assalamualaikum",
    "Tetap Semangat",
  ];

  @override
  Widget build(BuildContext context) {
    // Random pilih salah satu greetings
    final random = Random();
    final String randomGreeting = greetings[random.nextInt(greetings.length)];
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: height * 0.35,
              width: width,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/background.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 24, top: 50),
                child: Text(
                  "$randomGreeting $textUsername",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    shadows: [],
                  ),
                ),
              ),
            ),
            Container(
              width: width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Apa rencanamu hari ini?", style: sectionTitleStyle),
                    const SizedBox(height: 24),
                    Text(
                      "Hari ini kamu memiliki beberapa kegiatan!",
                      style: sectionTitleStyle,
                    ),
                    const SizedBox(height: 16),

                    SizedBox(
                      height: 120,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: <Widget>[
                          buildActivityCard(
                            title: "Trading App",
                            imagepath: "assets/images",
                          ),
                          SizedBox(width: 12),
                          buildActivityCard(
                            title: "Work",
                            imagepath: "assets/images",
                          ),
                          SizedBox(width: 12),

                          buildActivityCard(
                            title: "Work",
                            imagepath: "assets/images",
                          ),
                          SizedBox(width: 12),

                          buildActivityCard(
                            title: "Work",
                            imagepath: "assets/images",
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 400),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildActivityCard({required String title, required String imagepath}) {
  return Card(
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(15),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 180,
        height: 120,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imagepath),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.3),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    ),
  );
}
