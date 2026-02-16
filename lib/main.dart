import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Ground()));
}

class Ground extends StatefulWidget {
  const Ground({super.key});

  @override
  State<Ground> createState() => _GroundState();
}

class _GroundState extends State<Ground> {
  int runs = 0;
  int balls = 6;
  String runText = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[400],
      appBar: AppBar(
        title: Text("Mini Cricket", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Bat and Ball
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/bat.jpg",
                        height: 150,
                        width: 150,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Runs",
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                      Text(
                        "$runs",
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 20),
                Flexible(
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/ball.jpg",
                        height: 150,
                        width: 150,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Balls",
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                      Text(
                        "$balls",
                        style: TextStyle(fontSize: 25, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Last run / "NO"
            Text(
              runText,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black, // Changed color to black
              ),
            ),
            SizedBox(height: 20),

            // Bat / Reset Button (slightly smaller)
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (balls > 0) {
                    Random random = Random();
                    int run = random.nextInt(6) + 1;

                    if (run != 5) {
                      runs += run;
                      balls -= 1;
                      runText = run.toString();
                    } else {
                      runs = 0;
                      balls = 1;
                      runText = "NO";
                    }
                  } else {
                    runs = 0;
                    balls = 6;
                    runText = "";
                  }
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: balls > 0 ? Colors.blue[900] : Colors.red,
                foregroundColor: balls > 0 ? Colors.white : Colors.black,
                padding: EdgeInsets.symmetric(
                  horizontal: 60,
                  vertical: 20,
                ), // smaller
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                balls > 0 ? "Bat" : "Reset",
                style: TextStyle(
                  fontSize: balls > 0 ? 26 : 22, // slightly smaller
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}