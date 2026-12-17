import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Dropdowntaskali(),
  ));
}

class subjectlist {
  final String name;
  final String cat;

  subjectlist({required this.name, required this.cat});
}

List<subjectlist> subjects = [
  subjectlist(name: "AI", cat: "cs"),
  subjectlist(name: "Data Structures", cat: "cs"),
  subjectlist(name: "Algebra", cat: "math"),
  subjectlist(name: "Calculus", cat: "math"),
  subjectlist(name: "Grammar", cat: "Eng"),
  subjectlist(name: "Literature", cat: "Eng"),
];

class Dropdowntaskali extends StatefulWidget {
  const Dropdowntaskali({super.key});

  @override
  State<Dropdowntaskali> createState() => _DropdowntaskaliState();
}

class _DropdowntaskaliState extends State<Dropdowntaskali> {
  String selectedSubject = 'cs';
  List<subjectlist> filterList = [];
  String? selectedVal;

  void filterData() {
    filterList = subjects.where((element) => element.cat == selectedSubject).toList();
    selectedVal = null; // Reset dropdown value when subject changes
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    filterData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subject Selector'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Radio<String>(
                  value: 'cs',
                  groupValue: selectedSubject,
                  onChanged: (val) {
                    selectedSubject = val!;
                    filterData();
                  },
                ),
                const Text("CS"),
                Radio<String>(
                  value: 'math',
                  groupValue: selectedSubject,
                  onChanged: (val) {
                    selectedSubject = val!;
                    filterData();
                  },
                ),
                const Text("Maths"),
                Radio<String>(
                  value: 'Eng',
                  groupValue: selectedSubject,
                  onChanged: (val) {
                    selectedSubject = val!;
                    filterData();
                  },
                ),
                const Text("English"),
              ],
            ),
            const SizedBox(height: 20),
            DropdownButton<String>(
              isExpanded: true,
              value: selectedVal,
              hint: const Text("Select a subject"),
              items: filterList.map((e) {
                return DropdownMenuItem<String>(
                  value: e.name,
                  child: Text(e.name),
                );
              }).toList(),
              onChanged: (val) {
                setState(() {
                  selectedVal = val;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
