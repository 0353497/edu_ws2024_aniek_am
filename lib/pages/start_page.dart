import 'package:edu_ws2024_aniek_am/pages/game_page.dart';
import 'package:edu_ws2024_aniek_am/pages/ranking_page.dart';
import 'package:edu_ws2024_aniek_am/pages/settings_page.dart';
import 'package:flutter/material.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {});
    });
  }

  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              const Color.fromARGB(126, 255, 255, 255),
              BlendMode.modulate,
            ),
            image: AssetImage("assets/module_a_am/media-files/images/bg.jpg"),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 20,
            children: [
              Text(
                "Go skiing",
                style: Theme.of(context).textTheme.displayLarge,
              ),
              TextField(
                decoration: InputDecoration(hintText: "Player name"),
                controller: _controller,
              ),
              StartButton(
                onTap: _controller.value.text.isEmpty
                    ? () => showDialog(
                        context: context,
                        builder: (_) => Dialog(child: Text("Invalid")),
                      )
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                GamePage(playername: _controller.value.text),
                          ),
                        );
                      },
                text: "Start game",
              ),
              StartButton(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RankingPage()),
                  );
                },
                text: "Rankings",
              ),
              StartButton(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SettingsPage()),
                  );
                },
                text: "Settings",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StartButton extends StatelessWidget {
  const StartButton({super.key, required this.onTap, required this.text});
  final VoidCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 60,
      child: TextButton(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(RoundedRectangleBorder()),
          foregroundColor: const WidgetStatePropertyAll(Colors.black),
          backgroundColor: const WidgetStatePropertyAll(Color(0xff9dd4f9)),
        ),
        onPressed: onTap,
        child: Text(text),
      ),
    );
  }
}
