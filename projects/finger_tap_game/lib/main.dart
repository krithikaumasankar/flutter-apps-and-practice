
import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MainPage(),
  ));
}

// HOME PAGE

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.blueGrey,
              width: double.infinity,
              child: Center(
                child: MaterialButton(
                  color: Colors.white,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => GamePage(),
                      ),
                    );
                  },
                  child: Text("START PLAYER A"),
                ),
              ),
            ),
          ),

          Expanded(
            child: Container(
              color: Colors.redAccent,
              width: double.infinity,
              child: Center(
                child: MaterialButton(
                  color: Colors.white,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => GamePage(),
                      ),
                    );
                  },
                  child: Text("START PLAYER B"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// GAME PAGE

class GamePage extends StatefulWidget {
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {

  double blueCardHeight = 0;
  double redCardHeight = 0;

  int playerAscore = 0;
  int playerBscore = 0;

  int remainingSeconds = 15;

  Timer? gameTimer;

  bool initialised = false;
  bool gameOver = false;

  @override
  void initState() {
    super.initState();

    gameTimer = Timer.periodic(
      Duration(seconds: 1),
      (timer) {
        if (remainingSeconds > 0) {
          setState(() {
            remainingSeconds--;
          });
        }

        if (remainingSeconds == 0) {
          endGame();
        }
      },
    );
  }

  void playGame(bool isBlue, double maxHeight) {

    if (gameOver) return;

    setState(() {

      if (isBlue) {
        blueCardHeight += 30;
        redCardHeight -= 30;
        playerAscore += 5;
      } else {
        redCardHeight += 30;
        blueCardHeight -= 30;
        playerBscore += 5;
      }

      if (blueCardHeight < 0) {
        blueCardHeight = 0;
      }

      if (redCardHeight < 0) {
        redCardHeight = 0;
      }
    });

    if (blueCardHeight >= maxHeight ||
        redCardHeight >= maxHeight) {
      endGame();
    }
  }

  void endGame() {

    if (gameOver) return;

    gameOver = true;
    gameTimer?.cancel();

    String winner;

    if (playerAscore > playerBscore) {
      winner = "PLAYER A";
    } else if (playerBscore > playerAscore) {
      winner = "PLAYER B";
    } else {
      winner = "DRAW";
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          winner: winner,
          playerAscore: playerAscore,
          playerBscore: playerBscore,
        ),
      ),
    );
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {

          double maxHeight = constraints.maxHeight;

          if (!initialised) {
            blueCardHeight = maxHeight / 2;
            redCardHeight = maxHeight / 2;
            initialised = true;
          }

          return Column(
            children: [

              // PLAYER A

              Expanded(
                child: GestureDetector(
                  onTap: () {
                    playGame(true, maxHeight);
                  },
                  child: Container(
                    color: Colors.blueGrey,
                    width: double.infinity,
                    height: blueCardHeight,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "PLAYER A",
                            style: TextStyle(
                              fontSize: 25,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Score: $playerAscore",
                            style: TextStyle(
                              fontSize: 22,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // TIMER

              Container(
                width: double.infinity,
                color: Colors.black,
                padding: EdgeInsets.all(10),
                child: Center(
                  child: Text(
                    "TIME: $remainingSeconds",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              // PLAYER B

              Expanded(
                child: GestureDetector(
                  onTap: () {
                    playGame(false, maxHeight);
                  },
                  child: Container(
                    color: Colors.redAccent,
                    width: double.infinity,
                    height: redCardHeight,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "PLAYER B",
                            style: TextStyle(
                              fontSize: 25,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Score: $playerBscore",
                            style: TextStyle(
                              fontSize: 22,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

            ],
          );
        },
      ),
    );
  }
}

// RESULT PAGE

class ResultPage extends StatelessWidget {

  final String winner;
  final int playerAscore;
  final int playerBscore;

  ResultPage({
    required this.winner,
    required this.playerAscore,
    required this.playerBscore,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        width: double.infinity,
        color: Colors.black87,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "GAME OVER",
              style: TextStyle(
                fontSize: 35,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            Text(
              winner == "DRAW"
                  ? "IT'S A DRAW!"
                  : "$winner WINS!",
              style: TextStyle(
                fontSize: 28,
                color: Colors.yellow,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            Text(
              "PLAYER A SCORE: $playerAscore",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 15),

            Text(
              "PLAYER B SCORE: $playerBscore",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 40),

            MaterialButton(
              color: Colors.white,
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MainPage(),
                  ),
                  (route) => false,
                );
              },
              child: Text("HOME"),
            ),

          ],
        ),
      ),
    );
  }
}
