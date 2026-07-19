import 'package:flutter/material.dart';

class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments'),
      ),
      body: const Center(
        child: Text('Appointments Page - Coming Soon'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // controller.onAppointmentAdded(Appointment());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
