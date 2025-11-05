import 'package:flutter/material.dart';
import 'package:simple_app/calculation_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedValue = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "How many courses do you want to calculate",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 30),
            ),
            SizedBox(height: 20),
            DropdownButton(
              value: selectedValue,
              style: TextStyle(fontSize: 22, color: Colors.black),
              onChanged: (int? newValue) {
                setState(() {
                  selectedValue = newValue!;
                });
              },
              items:
                  <int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12].map((int value) {
                    return DropdownMenuItem<int>(value: value, child: Text("$value"));
                  }).toList(),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return CalculationPage(courseNumber: selectedValue);
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
              ),
              child: const Text("Next", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
