import 'package:patients/models/patient.dart';
import 'package:patients/repositories/patients_repository.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

final visitsProvider = provider(
  (ref) => VisitsController(ref(visitsRepositoryProvider)),
);

class VisitsController {
  final VisitsRepository visitsRepository;
  VisitsController(this.visitsRepository);

  late final visits = computed(
    () => visitsRepository.visitsSignal(),
    debugLabel: 'visits.visits',
  );

  void onVisitRemoved(Visit visit) {
    visitsRepository.remove(visit);
  }
}
