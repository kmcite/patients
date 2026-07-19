import 'dart:async';

import 'package:patients/utils/locator.dart';
import 'package:patients/utils/store_service.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../models/patient.dart';

final patientsRepositoryProvider =
    provider((ref) => PatientsRepository(ref(storeServiceProvider)));

class PatientsRepository {
  final StoreService storeService;
  StreamSubscription? streamSubscription;
  PatientsRepository(this.storeService) {
    streamSubscription = storeService
        .watch<PatientNew>()
        .listen((data) => patientsSignal.set(data));
  }
  final patientsSignal = signal(<PatientNew>[]);
  late final searchByName = (String name) => computed(
        () => patientsSignal.where(
          (pt) => pt.name.contains(name),
        ),
      );
  Future<int> put(PatientNew patientNew) async {
    return await storeService.put<PatientNew>(patientNew);
  }

  Future<void> dispose() async {
    await streamSubscription?.cancel();
  }
}

class VisitsRepository {
  final visitsSignal = signal(<Visit>[]);
}
