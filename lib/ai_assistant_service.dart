import 'package:google_generative_ai/google_generative_ai.dart';

class AIAssistant {
  static const String _apiKey =
      'AIzaSyBSmP0X9zr8R1qRpGbJXvrklWQujjAIIjw'; // Replace with your API key

  static Future<Map<String, dynamic>> analyzeSymptoms(
    String symptoms, {
    int? age,
  }) async {
    try {
      final model = GenerativeModel(model: 'gemini-pro', apiKey: _apiKey);

      final prompt = '''
You are a hospital appointment assistant. Analyze these symptoms and respond with ONLY a JSON object:

Symptoms: $symptoms
Age: ${age ?? 'Not provided'}

Available departments: General Medicine, Cardiology, Neurology, Orthopedics, Pediatrics, ENT, Dermatology

Respond with this exact JSON format:
{
  "department": "department_name",
  "urgency": "Low/Medium/High",
  "timeSlot": "time",
  "explanation": "brief explanation"
}

Rules:
- High urgency: chest pain, breathing issues, severe symptoms
- Medium urgency: fever, pain, infections
- Low urgency: routine checkups
- Time slots: High=9:00 AM, Medium=11:00 AM, Low=2:00 PM
- If age < 18, use Pediatrics department
''';

      final response = await model.generateContent([Content.text(prompt)]);
      final responseText = response.text ?? '';

      
      try {
        final jsonStart = responseText.indexOf('{');
        final jsonEnd = responseText.lastIndexOf('}') + 1;
        if (jsonStart != -1 && jsonEnd > jsonStart) {
          final jsonStr = responseText.substring(jsonStart, jsonEnd);
          // Simple JSON parsing (minimal implementation)
          return _parseSimpleJson(jsonStr);
        }
      } catch (e) {
        // Fallback to rule-based if JSON parsing fails
      }

      // Fallback to rule-based logic
      return _fallbackAnalysis(symptoms, age: age);
    } catch (e) {
      // Fallback to rule-based logic if API fails
      return _fallbackAnalysis(symptoms, age: age);
    }
  }

  static Map<String, dynamic> _parseSimpleJson(String jsonStr) {
    // Minimal JSON parser for the specific format we expect
    final lines = jsonStr.split('\n');
    String department = 'General Medicine';
    String urgency = 'Low';
    String timeSlot = '2:00 PM';
    String explanation = 'Based on your symptoms.';

    for (String line in lines) {
      line = line.trim().replaceAll('"', '').replaceAll(',', '');
      if (line.contains('department:')) {
        department = line.split(':')[1].trim();
      } else if (line.contains('urgency:')) {
        urgency = line.split(':')[1].trim();
      } else if (line.contains('timeSlot:')) {
        timeSlot = line.split(':')[1].trim();
      } else if (line.contains('explanation:')) {
        explanation = line.split(':')[1].trim();
      }
    }

    return {
      'department': department,
      'urgency': urgency,
      'timeSlot': timeSlot,
      'explanation': explanation,
    };
  }

  static Map<String, dynamic> _fallbackAnalysis(String symptoms, {int? age}) {
    symptoms = symptoms.toLowerCase();

    String department = _getDepartment(symptoms, age);
    String urgency = _getUrgency(symptoms);
    String timeSlot = _getTimeSlot(urgency);
    String explanation =
        'Based on your symptoms, $department department is recommended.';

    return {
      'department': department,
      'urgency': urgency,
      'timeSlot': timeSlot,
      'explanation': explanation,
    };
  }

  static String _getDepartment(String symptoms, int? age) {
    if (age != null && age < 18) return 'Pediatrics';
    if (symptoms.contains('chest') || symptoms.contains('heart'))
      return 'Cardiology';
    if (symptoms.contains('headache') || symptoms.contains('dizzy'))
      return 'Neurology';
    if (symptoms.contains('bone') || symptoms.contains('joint'))
      return 'Orthopedics';
    if (symptoms.contains('ear') || symptoms.contains('throat')) return 'ENT';
    if (symptoms.contains('skin') || symptoms.contains('rash'))
      return 'Dermatology';
    return 'General Medicine';
  }

  static String _getUrgency(String symptoms) {
    if (symptoms.contains('severe') || symptoms.contains('chest pain'))
      return 'High';
    if (symptoms.contains('fever') || symptoms.contains('pain'))
      return 'Medium';
    return 'Low';
  }

  static String _getTimeSlot(String urgency) {
    if (urgency == 'High') return '9:00 AM';
    if (urgency == 'Medium') return '11:00 AM';
    return '2:00 PM';
  }
}
