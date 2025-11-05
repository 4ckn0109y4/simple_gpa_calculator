import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key, required this.value});
  final double value;

  @override
  Widget build(BuildContext context) {
    String appreciation = "";
    if (value == 4) {
      appreciation = "Fantastic!";
    } else if (value >= 3.7) {
      appreciation = "Excellent!";
    } else if (value >= 3.5) {
      appreciation = "Amazing!";
    } else if (value >= 3) {
      appreciation = "Very Good!";
    } else if (value >= 2.5) {
      appreciation = "Good!";
    } else if (value >= 2) {
      appreciation = "Not Bad!";
    } else {
      appreciation = "Looks like you have to stady hard!";
    }

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$value", style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold)),
            Text(
              appreciation,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
