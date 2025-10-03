import 'dart:math';

import 'package:edu_ws2024_aniek_am/pages/start_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:sensors_plus/sensors_plus.dart';

class GamePage extends StatefulWidget {
  const GamePage({
    super.key,
    required this.playername,
    this.playerColor = Colors.blue,
  });
  final String playername;
  final Color playerColor;
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  Duration elapsedTime = Duration.zero;
  Alignment obsticalePos = Alignment(0, .7);
  Alignment tressPos = Alignment(1.5, 0.8);
  bool showObsticale = true;
  bool isPaused = false;
  bool isCoin = true;
  Alignment playerPos = Alignment(1, 0.8);
  Color playerColor = Colors.blue;
  bool isInvincable = false;

  @override
  void initState() {
    super.initState();
    _ticker = Ticker((duration) => onTick(duration));
    _ticker.start();
    setState(() {
      playerColor = widget.playerColor;
    });
  }

  void onTick(Duration duration) async {
    setState(() {
      elapsedTime = duration;
    });
    if (elapsedTime.inSeconds % 5 == 0) {
      if (Random().nextDouble() > .5) {
        setState(() {
          isCoin = false;
        });
      } else {
        setState(() {
          isCoin = true;
        });
      }

      moveObsticale();
      setState(() {});
    } else {
      if (showObsticale) {
        setState(() {
          showObsticale = false;
        });
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
    _ticker.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        toolbarHeight: 150,
        leading: IconButton(
          icon: Icon(isPaused ? Icons.play_arrow : Icons.pause),
          onPressed: () {
            if (isPaused) {
              _ticker.start();
            } else {
              _ticker.stop();
              showDialog(
                context: context,
                builder: (context) => Dialog(
                  backgroundColor: Colors.transparent,
                  child: Center(
                    child: Text(
                      "Game suspended...",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                  ),
                ),
              );
            }
          },
        ),
        backgroundColor: Colors.transparent,
        actions: [
          Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                widget.playername,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Row(
                spacing: 10,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/module_a_am/media-files/images/coin.png",
                    width: 20,
                  ),
                  Text("0"),
                ],
              ),
              Text(
                "${elapsedTime.inSeconds} s",
                style: TextStyle(color: Colors.yellow),
              ),
            ],
          ),
          SizedBox(width: 50),
        ],
      ),
      body: StreamBuilder(
        stream: accelerometerEventStream(),
        builder: (context, asyncSnapshot) {
          return GestureDetector(
            onLongPressDown: (details) {
              if (playerColor != Colors.black) {
                setState(() {
                  isInvincable = true;
                  playerColor = Colors.black;
                });
              }
            },
            onLongPressCancel: () {
              setState(() {
                isInvincable = false;
                playerColor = widget.playerColor;
              });
            },
            onPanUpdate: (details) {
              if (details.delta.dx > 3) {
                showDialog(
                  context: context,
                  builder: (_) => Dialog(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        spacing: 10,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "The game is in progress. are you sure you want to quit?",
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              StartButton(
                                onTap: () {
                                  _ticker.stop();
                                  Navigator.pop(context);
                                },
                                text: "no",
                              ),
                              TextButton(
                                onPressed: () {
                                  _ticker.stop();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => StartPage(),
                                    ),
                                  );
                                },
                                child: Text("yes"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
              if (details.delta.dx < -3) {}
            },
            onTap: () => _jump(),
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(
                    "assets/module_a_am/media-files/images/bg.jpg",
                  ),
                ),
              ),
              child: Stack(
                children: [
                  AnimatedAlign(
                    duration: Duration(seconds: 5),
                    alignment: tressPos,
                    child: Transform.scale(
                      scaleY: 3,
                      scaleX: 2.2,
                      child: Image.asset(
                        fit: BoxFit.cover,
                        "assets/module_a_am/media-files/images/trees.png",
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment(0, 1.4),
                    child: RightRotation(
                      asyncSnapshot: asyncSnapshot,
                      child: Transform.scale(
                        scaleX: 2,
                        child: Container(
                          color: Colors.white,
                          width: MediaQuery.of(context).size.width,
                          height: 200,
                        ),
                      ),
                    ),
                  ),
                  RightRotation(
                    asyncSnapshot: asyncSnapshot,
                    child: AnimatedAlign(
                      curve: Curves.bounceInOut,
                      alignment: playerPos,
                      duration: Duration(milliseconds: 400),
                      child: SizedBox(
                        width: 200,
                        height: 300,
                        child: ShaderMask(
                          shaderCallback: (bounds) {
                            return LinearGradient(
                              colors: <Color>[playerColor, playerColor],
                              tileMode: TileMode.repeated,
                            ).createShader(bounds);
                          },
                          child: Image.asset(
                            "assets/module_a_am/media-files/images/skiing_person.png",
                          ),
                        ),
                      ),
                    ),
                  ),

                  if (showObsticale)
                    RightRotation(
                      asyncSnapshot: asyncSnapshot,
                      child: AnimatedAlign(
                        alignment: obsticalePos,
                        duration: Duration(milliseconds: 1500),
                        child: Row(
                          spacing: 10,
                          children: [
                            SizedBox(
                              width: 50,
                              child: Image.asset(
                                isCoin
                                    ? "assets/module_a_am/media-files/images/coin.png"
                                    : "assets/module_a_am/media-files/images/obstacle.png",
                              ),
                            ),
                            if (isCoin)
                              SizedBox(
                                width: 50,
                                child: Image.asset(
                                  "assets/module_a_am/media-files/images/coin.png",
                                ),
                              ),
                            if (isCoin)
                              SizedBox(
                                width: 50,
                                child: Image.asset(
                                  "assets/module_a_am/media-files/images/coin.png",
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _jump() async {
    setState(() {
      playerPos = Alignment(1, -.8);
    });
    await Future.delayed(Duration(milliseconds: 300));
    setState(() {
      playerPos = Alignment(1, 0.8);
    });
  }

  void moveObsticale() async {
    setState(() {
      tressPos = Alignment(0, .7);
      showObsticale = true;
      obsticalePos = Alignment(1.5, 0.8);
    });

    await Future.delayed(Duration(milliseconds: 1000));
    if (mounted) {
      setState(() {
        tressPos = Alignment(0, .7);
        obsticalePos = Alignment(-1, 0.8);
        showObsticale = true;
      });
    }
  }
}

class RightRotation extends StatelessWidget {
  const RightRotation({
    super.key,
    required this.asyncSnapshot,
    required this.child,
  });

  final AsyncSnapshot<AccelerometerEvent> asyncSnapshot;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: (asyncSnapshot.data != null && asyncSnapshot.data!.x.isNegative)
          ? pi / 10 - (asyncSnapshot.data!.x * 0.1)
          : pi / 10,
      child: child,
    );
  }
}
