import 'dart:math';
import 'ai_assistant_service.dart';

final doctorsByDepartment = {
  'Cardiology': ['Dr. Ravi', 'Dr. Kumar'],
  'Neurology': ['Dr. Priya', 'Dr. Anitha'],
  'Orthopedics': ['Dr. Arun', 'Dr. Mahesh'],
  'General Medicine': ['Dr. Suresh', 'Dr. Meena'],
  'Pediatrics': ['Dr. Kavya', 'Dr. Rajesh'],
  'ENT': ['Dr. Srinivas', 'Dr. Lakshmi'],
  'Dermatology': ['Dr. Ramesh', 'Dr. Pooja'],
};

List<Map<String, String>> bookedAppointments = [];

Future<Map<String, String>> simulateGeminiAI(
  String problem, {
  int? age,
}) async {
  final aiResult =
      await AIAssistant.analyzeSymptoms(problem, age: age);

  final rand = Random();
  final String department = aiResult['department'];
  final List<String>? doctors = doctorsByDepartment[department];

  final String doctor =
      doctors != null && doctors.isNotEmpty
          ? doctors[rand.nextInt(doctors.length)]
          : 'Dr. Available';

  return {
    'department': department,
    'priority': aiResult['urgency'],
    'doctor': doctor,
    'timeSlot': aiResult['timeSlot'],
    'explanation': aiResult['explanation'],
  };
}


Future<void> bookPatientAppointment(
  String patientName,
  String problem, {
  int? age,
}) async {
  final aiResult = await simulateGeminiAI(problem, age: age);

  bookedAppointments.add({
    'patientName': patientName,
    'problem': problem,
    'department': aiResult['department']!,
    'doctor': aiResult['doctor']!,
    'time': aiResult['timeSlot']!,
    'priority': aiResult['priority']!,
    'status': 'upcoming',
  });
}
