class Appointment {
  final String id;
  final String patientId;
  final String patientName;
  final String symptoms;
  final String department;
  final String priority;
  final DateTime date;
  final String time;
  final String token;
  final String status;
  final DateTime createdAt;

  Appointment({
    required this.id,
    required this.patientId,
    required this.patientName,
    required this.symptoms,
    required this.department,
    required this.priority,
    required this.date,
    required this.time,
    required this.token,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientId': patientId,
      'patientName': patientName,
      'symptoms': symptoms,
      'department': department,
      'priority': priority,
      'date': date.toIso8601String(),
      'time': time,
      'token': token,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      patientId: json['patientId'],
      patientName: json['patientName'],
      symptoms: json['symptoms'],
      department: json['department'],
      priority: json['priority'],
      date: DateTime.parse(json['date']),
      time: json['time'],
      token: json['token'],
      status: json['status'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}