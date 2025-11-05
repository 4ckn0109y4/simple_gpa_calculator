import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:simple_app/info_page.dart';
import 'package:simple_app/result_page.dart';

class CalculationPage extends StatefulWidget {
  const CalculationPage({super.key, required this.courseNumber});
  final int courseNumber;

  @override
  State<CalculationPage> createState() => _CalculationPageState();
}

class _CalculationPageState extends State<CalculationPage> {
  // Lists to hold dynamic controllers
  late List<TextEditingController> creditControllers;
  late List<TextEditingController> gradeControllers;

  double cgpa = 0;

  @override
  void initState() {
    super.initState();
    // Initialize lists of controllers based on course number
    creditControllers = List.generate(widget.courseNumber, (_) => TextEditingController());
    gradeControllers = List.generate(widget.courseNumber, (_) => TextEditingController());
  }

  @override
  void dispose() {
    // Always dispose controllers to avoid memory leaks
    for (var controller in creditControllers) {
      controller.dispose();
    }
    for (var controller in gradeControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void calculateCGPA() {
    double totalWeightedGrades = 0;
    int totalCredits = 0;

    for (int i = 0; i < widget.courseNumber; i++) {
      int? credit = int.tryParse(creditControllers[i].text);
      double? grade = double.tryParse(gradeControllers[i].text);

      if (credit != null && grade != null) {
        totalWeightedGrades += credit * grade;
        totalCredits += credit;
      }
    }

    if (totalCredits > 0) {
      setState(() {
        cgpa = totalWeightedGrades / totalCredits;
      });

      Navigator.push(context, MaterialPageRoute(builder: (context) => ResultPage(value: cgpa)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all valid fields.")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return InfoPage();
                  },
                ),
              );
            },
            icon: Icon(Icons.info),
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text("Credit Hour", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Course Grade", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: widget.courseNumber,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: creditControllers[index],
                            keyboardType: TextInputType.number,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            decoration: InputDecoration(
                              labelText: "Credit ${index + 1}",
                              border: const OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: gradeControllers[index],
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                            decoration: InputDecoration(
                              labelText: "Grade ${index + 1}",
                              border: const OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateCGPA,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Calculate CGPA", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
