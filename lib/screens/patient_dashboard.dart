import 'package:flutter/material.dart';
import 'my_appointments.dart';
import 'login_screen.dart';

// Global in-memory appointment storage
List<Map<String, String>> bookedAppointments = [];

class PatientDashboard extends StatefulWidget {
  const PatientDashboard({super.key});

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> {
  DateTime? selectedDate;
  String? selectedDepartment;
  final problemController = TextEditingController();

  final departments = [
    'Cardiology',
    'Neurology',
    'Orthopedics',
    'General Medicine',
  ];

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> bookAppointment() async {
    if (selectedDate == null || selectedDepartment == null || problemController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all details')),
      );
      return;
    }

    // AI simulation
    String allocatedDoctor = simulateDoctorAI(selectedDepartment!);
    String allocatedTime = simulateTimeSlot(allocatedDoctor);

    bookedAppointments.add({
      'doctor': allocatedDoctor,
      'department': selectedDepartment!,
      'date': '${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}',
      'time': allocatedTime,
      'problem': problemController.text,
      'priority': allocatedDoctor.contains('Dr.') ? 'Urgent' : 'Normal',
      'status': 'upcoming',
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Appointment Booked ✅'),
        content: Text(
            'Doctor: $allocatedDoctor\nDepartment: $selectedDepartment\nDate: ${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}\nTime: $allocatedTime'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MyAppointmentsScreen()),
              );
            },
            child: const Text('View My Appointments'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text('Back to Login'),
          ),
        ],
      ),
    );
  }

  String simulateDoctorAI(String department) {
    final doctorsByDept = {
      'Cardiology': ['Dr. Ravi', 'Dr. Kumar'],
      'Neurology': ['Dr. Priya', 'Dr. Anitha'],
      'Orthopedics': ['Dr. Arun', 'Dr. Mahesh'],
      'General Medicine': ['Dr. Suresh', 'Dr. Meena'],
    };
    final doctors = doctorsByDept[department]!;
    return doctors[(DateTime.now().millisecondsSinceEpoch ~/ 1000) % doctors.length];
  }

  String simulateTimeSlot(String doctor) {
    final slots = ['10:00', '10:30', '11:00', '11:30', '12:00'];
    return slots[(DateTime.now().millisecondsSinceEpoch ~/ 1000) % slots.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff6f6bd8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text(
                '🧑‍⚕️ Book Appointment',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.calendar_today),
                      title: Text(selectedDate == null
                          ? 'Select Appointment Date'
                          : '${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}'),
                      onTap: pickDate,
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Select Department'),
                      value: selectedDepartment,
                      items: departments
                          .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                          .toList(),
                      onChanged: (value) => setState(() => selectedDepartment = value),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: problemController,
                      maxLines: 3,
                      decoration: const InputDecoration(labelText: 'Describe your problem'),
                    ),
                    const SizedBox(height: 25),
                    Center(
                      child: ElevatedButton(
                        onPressed: bookAppointment,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                        ),
                        child: const Text('Book Appointment', style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
