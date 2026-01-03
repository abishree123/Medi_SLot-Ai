import 'package:flutter/material.dart';
import '../ai_assistant_service.dart';

class BookAppointment extends StatefulWidget {
  const BookAppointment({super.key});

  @override
  State<BookAppointment> createState() => _BookAppointmentState();
}

class _BookAppointmentState extends State<BookAppointment> {
  final TextEditingController _symptomsController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  Map<String, dynamic>? _aiResult;

  @override
  void dispose() {
    _symptomsController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _analyzeSymptoms() async {
    if (_symptomsController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please describe your symptoms'),
          backgroundColor: Colors.red[400],
        ),
      );
      return;
    }

    setState(() {
      _aiResult = {'loading': true};
    });

    int? age = _ageController.text.isNotEmpty ? int.tryParse(_ageController.text) : null;
    
    try {
      final result = await AIAssistant.analyzeSymptoms(_symptomsController.text, age: age);
      setState(() {
        _aiResult = result;
      });
    } catch (e) {
      setState(() {
        _aiResult = {
          'department': 'General Medicine',
          'urgency': 'Low',
          'timeSlot': '2:00 PM',
          'explanation': 'Error occurred. Using default recommendation.',
        };
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Book Appointment'),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue[600],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Icon(Icons.medical_services, size: 48, color: Colors.white),
                  const SizedBox(height: 12),
                  const Text(
                    'AI Medical Assistant',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Input Form
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    TextField(
                      controller: _symptomsController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Describe your symptoms',
                        hintText: 'e.g., chest pain, headache, fever...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: Icon(Icons.description, color: Colors.blue[600]),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: 120,
                      child: TextField(
                        controller: _ageController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Age',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: Icon(Icons.person, color: Colors.blue[600]),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _analyzeSymptoms,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[600],
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.psychology, color: Colors.white),
                            SizedBox(width: 8),
                            Text('Analyze with Gemini AI', style: TextStyle(color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Results
            if (_aiResult != null) ...[
              if (_aiResult!['loading'] == true)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        CircularProgressIndicator(color: Colors.blue[600]),
                        const SizedBox(height: 16),
                        const Text('Analyzing with Gemini AI...'),
                      ],
                    ),
                  ),
                )
              else
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.psychology, color: Colors.blue[600]),
                            const SizedBox(width: 8),
                            const Text('AI Recommendation', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // Department
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blue[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.local_hospital, color: Colors.blue[700]),
                              const SizedBox(width: 12),
                              Text('Department: ${_aiResult!['department']}', 
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        
                        // Urgency & Time
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: _aiResult!['urgency'] == 'High' ? Colors.red[100] : 
                                         _aiResult!['urgency'] == 'Medium' ? Colors.orange[100] : Colors.green[100],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Icon(
                                      _aiResult!['urgency'] == 'High' ? Icons.warning : 
                                      _aiResult!['urgency'] == 'Medium' ? Icons.info : Icons.check_circle,
                                      color: _aiResult!['urgency'] == 'High' ? Colors.red[700] : 
                                             _aiResult!['urgency'] == 'Medium' ? Colors.orange[700] : Colors.green[700],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(_aiResult!['urgency'], 
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.green[100],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Icon(Icons.access_time, color: Colors.green[700]),
                                    const SizedBox(height: 8),
                                    Text(_aiResult!['timeSlot'], 
                                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // Explanation
                        Text(_aiResult!['explanation']),
                        const SizedBox(height: 12),
                        
                        // Book Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text('Appointment Booked!'),
                                  backgroundColor: Colors.green[600],
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green[600],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.calendar_today, color: Colors.white),
                                SizedBox(width: 8),
                                Text('Book Appointment', style: TextStyle(color: Colors.white)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}