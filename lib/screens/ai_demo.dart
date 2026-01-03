import 'package:flutter/material.dart';
import '../ai_assistant_service.dart';

class AIDemo extends StatefulWidget {
  const AIDemo({super.key});

  @override
  State<AIDemo> createState() => _AIDemoState();
}

class _AIDemoState extends State<AIDemo> {
  final TextEditingController _controller = TextEditingController();
  String _result = '';

  final List<String> _examples = [
    'chest pain and shortness of breath',
    'severe headache and dizziness',
    'back pain and joint stiffness',
    'skin rash and itching',
    'ear pain and hearing problems',
    'fever and vomiting',
  ];

  void _testAI(String symptoms) {
    var result = AIAssistant.analyzeSymptoms(symptoms);
    setState(() {
      _result = '''
Department: ${result['department']}
Urgency Level: ${result['urgency']}
Suggested Time Slot: ${result['timeSlot']}
Explanation: ${result['explanation']}
Disclaimer: This is not a medical diagnosis. Please consult a doctor.
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Assistant Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter symptoms',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _testAI(_controller.text),
              child: const Text('Analyze'),
            ),
            const SizedBox(height: 20),
            const Text('Quick Examples:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _examples.map((example) => 
                ElevatedButton(
                  onPressed: () {
                    _controller.text = example;
                    _testAI(example);
                  },
                  child: Text(example, style: const TextStyle(fontSize: 12)),
                )
              ).toList(),
            ),
            const SizedBox(height: 20),
            if (_result.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(_result, style: const TextStyle(fontSize: 16)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}