import 'package:patients/models/duty.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

final dutiesRepositoryProvider = provider((ref) => DutiesRepository());

class DutiesRepository {
  final dutiesSignal = signal<List<Duty>>([]);
}
