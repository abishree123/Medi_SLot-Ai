import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'patient_dashboard.dart';

class MyAppointmentsScreen extends StatelessWidget {
  const MyAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Appointments'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: bookedAppointments.length,
              itemBuilder: (context, index) {
                final p = bookedAppointments[index];
                return ListTile(
                  leading: CircleAvatar(child: Text('A-${index + 1}')),
                  title: Text('${p['department']}'),
                  subtitle: Text('${p['problem']} • ${p['time']}'),
                  trailing: Chip(label: Text('${p['status']}')),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: () {
                // Back to Login
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              child: const Text('Back to Login'),
            ),
          ),
        ],
      ),
    );
  }
}
