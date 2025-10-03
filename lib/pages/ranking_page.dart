import 'package:flutter/material.dart';

class RankingPage extends StatelessWidget {
  const RankingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100,
        leading: TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("back"),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Rankings",
              style: Theme.of(context).textTheme.displayMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),

            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        "ranking",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "player name",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "coin",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "duration",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (constext, index) => SizedBox(
                        height: 50,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(index.toString()),
                            Text("xxx"),
                            Text("xxx"),
                            Text("xxx"),
                          ],
                        ),
                      ),
                      separatorBuilder: (context, index) =>
                          Container(height: 2, color: Colors.grey),
                      itemCount: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
