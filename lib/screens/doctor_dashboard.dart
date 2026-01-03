import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'patient_dashboard.dart';
import 'patient_dashboard.dart';

class DoctorDashboard extends StatelessWidget {
  const DoctorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff6f6bd8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '👨‍⚕️ Doctor',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          // Logout → Back to login
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const LoginScreen()),
                            (route) => false,
                          );
                        },
                        icon: const Icon(Icons.logout),
                        label: const Text('Logout'),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          // Direct Back to Login
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const LoginScreen()),
                            (route) => false,
                          );
                        },
                        child: const Text('Back to Login'),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // Appointment List
              Expanded(
                child: ListView.builder(
                  itemCount: bookedAppointments.length,
                  itemBuilder: (context, index) {
                    final p = bookedAppointments[index];
                    Color dotColor;
                    switch (p['status']) {
                      case 'upcoming':
                        dotColor = p['priority'] == 'Urgent'
                            ? Colors.red
                            : Colors.blue;
                        break;
                      case 'called':
                        dotColor = Colors.green;
                        break;
                      case 'completed':
                        dotColor = Colors.black;
                        break;
                      default:
                        dotColor = Colors.blue;
                    }
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: dotColor,
                        child: Text((index + 1).toString(),
                            style: const TextStyle(color: Colors.white)),
                      ),
                      title: Text('${p['department']} • ${p['problem']}'),
                      subtitle: Text('${p['doctor']} • ${p['time']}'),
                      trailing: ElevatedButton(
                        onPressed: p['status'] == 'completed'
                            ? null
                            : () {
                                bookedAppointments[index]['status'] = 'called';
                              },
                        child: const Text('Call Next'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
