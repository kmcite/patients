import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:patients/business/visits_bloc.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

import 'visit_form.dart';

class VisitsView extends SignalWidget {
  const VisitsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.of(visitsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visits'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: controller.visits.length,
          itemBuilder: (context, index) {
            final visit = controller.visits[index];
            return ListTile(
              title: Text(visit.diagnosis),
              subtitle: Text(
                visit.patient.target?.name ?? 'Unknown',
              ),
              onTap: () {
                context.push(
                  VisitForm(initialVisit: visit),
                );
              },
              onLongPress: () => controller.onVisitRemoved(visit),
            );
          },
        ),
      ),
    );
  }
}
