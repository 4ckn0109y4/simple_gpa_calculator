import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        padding: EdgeInsets.all(10.0),
        child: Column(
          children: [
            Text("Hello there!", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text("This app is made by the King of Pirates😁:", style: TextStyle(fontSize: 20)),
            Text("EYUEL ADISU", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            Text("I hope this app helps you with your grade calculation.", style: TextStyle(fontSize: 20)),
            Text("Long live the Monkey D. Luffy☠️", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
