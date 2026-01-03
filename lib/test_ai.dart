import 'ai_assistant_service.dart';

void main() {
  // Test cases
  List<Map<String, dynamic>> testCases = [
    {'symptoms': 'chest pain and shortness of breath', 'age': 45},
    {'symptoms': 'severe headache and dizziness', 'age': null},
    {'symptoms': 'back pain and joint stiffness', 'age': 35},
    {'symptoms': 'skin rash and itching', 'age': null},
    {'symptoms': 'ear pain and hearing problems', 'age': null},
    {'symptoms': 'fever and vomiting', 'age': 8}, // Child case
  ];

  print('=== Hospital AI Assistant Demo ===\n');

  for (var testCase in testCases) {
    print('Patient symptoms: ${testCase['symptoms']}');
    if (testCase['age'] != null) {
      print('Patient age: ${testCase['age']}');
    }
    
    var result = AIAssistant.analyzeSymptoms(
      testCase['symptoms'], 
      age: testCase['age']
    );

    print('Department: ${result['department']}');
    print('Urgency Level: ${result['urgency']}');
    print('Suggested Time Slot: ${result['timeSlot']}');
    print('Explanation: ${result['explanation']}');
    print('Disclaimer: This is not a medical diagnosis. Please consult a doctor.');
    print('${'=' * 50}\n');
  }
}