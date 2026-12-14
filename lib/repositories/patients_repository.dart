import 'dart:async';

import 'package:patients/utils/locator.dart';
import 'package:patients/utils/store_service.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../models/patient.dart';

final patientsRepositoryProvider = provider(
  (ref) => PatientsRepository(ref(storeServiceProvider)),
);

class PatientsRepository {
  final StoreService storeService;
  StreamSubscription? streamSubscription;
  PatientsRepository(this.storeService) {
    streamSubscription = storeService.watch<PatientNew>().listen(
      (data) => patientsSignal.set(data),
    );
  }
  final patientsSignal = signal(
    <PatientNew>[],
    debugLabel: 'patientsRepository.patientsSignal',
  );
  late final searchByName = (String name) => computed(
    () => patientsSignal.where(
      (pt) => pt.name.contains(name),
    ),
    debugLabel: 'patientsRepository.searchByName($name)',
  );
  Future<int> put(PatientNew patientNew) async {
    return await storeService.put<PatientNew>(patientNew);
  }

  Future<void> dispose() async {
    await streamSubscription?.cancel();
  }
}

final visitsRepositoryProvider = provider(
  (ref) => VisitsRepository(ref(storeServiceProvider)),
);

class VisitsRepository {
  final StoreService storeService;
  StreamSubscription? _subscription;
  VisitsRepository(this.storeService) {
    _subscription = storeService.watch<Visit>().listen(
      (data) => visitsSignal.set(data),
    );
  }
  final visitsSignal = signal(
    <Visit>[],
    debugLabel: 'visitsRepository.visitsSignal',
  );

  Future<void> dispose() async {
    await _subscription?.cancel();
  }

  void remove(Visit visit) {
    storeService.remove<Visit>(visit.id);
  }

  void put(Visit visit) {
    storeService.put(visit);
  }
}
