import 'package:edu_ws2024_aniek_am/pages/start_page.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final List<Color> colors = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.yellow,
  ];
  double _value = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            SizedBox(
              width: 300,
              child: ShaderMask(
                shaderCallback: (bounds) {
                  return LinearGradient(
                    colors: <Color>[
                      colors[_value.toInt()],
                      colors[_value.toInt()],
                    ],
                    tileMode: TileMode.repeated,
                  ).createShader(bounds);
                },
                child: Image.asset(
                  "assets/module_a_am/media-files/images/skiing_person.png",
                ),
              ),
            ),
            SizedBox(
              width: 300,
              child: Slider(
                activeColor: colors[_value.toInt()],
                min: 0,
                max: colors.length - 1,
                divisions: colors.length,
                value: _value,
                onChanged: (double newValue) {
                  setState(() {
                    _value = newValue;
                  });
                },
              ),
            ),
            StartButton(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => StartPage()),
                );
              },
              text: "Done",
            ),
          ],
        ),
      ),
    );
  }
}
