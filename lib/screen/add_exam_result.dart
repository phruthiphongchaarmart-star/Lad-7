import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class AddExamResultScreen extends StatefulWidget {
  const AddExamResultScreen({super.key});

  @override
  State<AddExamResultScreen> createState() => _AddExamResultScreenState();
}

class _AddExamResultScreenState extends State<AddExamResultScreen> {
  final _studentCtrl = TextEditingController();
  final _courseCtrl = TextEditingController();
  final _pointCtrl = TextEditingController();

  Future<void> addExamResult() async {
    final response = await http.post(
      Uri.parse('http://192.168.1.49/%E0%B9%82%E0%B8%9B%E0%B8%A3%E0%B9%80%E0%B8%88%E0%B8%84%E0%B8%97%E0%B9%8D%E0%B8%B2%E0%B8%95%E0%B8%B2%E0%B8%A3%E0%B8%B2%E0%B8%87%E0%B8%99%E0%B8%B1%E0%B8%81%E0%B9%80%E0%B8%A3%E0%B8%B5%E0%B8%A2%E0%B8%99,%E0%B8%A3%E0%B8%B2%E0%B8%A2%E0%B8%8A%E0%B8%B7%E0%B9%88%E0%B8%AD%E0%B8%A7%E0%B8%B4%E0%B8%8A%E0%B8%B2,%E0%B8%84%E0%B8%B0%E0%B9%81%E0%B8%99%E0%B8%99%E0%B8%A7%E0%B8%B4%E0%B8%8A%E0%B8%B2/api/exam_result.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'student': _studentCtrl.text,
        'course': _courseCtrl.text,
        'point': double.tryParse(_pointCtrl.text) ?? 0,
      }),
    );
    if (response.statusCode == 200) {
      Navigator.pop(context, true);
    } else {
      throw Exception('Failed to add exam result.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Exam Result')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _studentCtrl,
              decoration: const InputDecoration(labelText: 'Student'),
            ),
            TextField(
              controller: _courseCtrl,
              decoration: const InputDecoration(labelText: 'Course'),
            ),
            TextField(
              controller: _pointCtrl,
              decoration: const InputDecoration(labelText: 'Score'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: addExamResult,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
