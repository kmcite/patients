import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

final hospitalRepositoryProvider = provider((ref) => HospitalRepository());

class HospitalRepository {
  final nameSignal = signal('');
  final citySignal = signal('');
  final infoSignal = signal('');

  void onNameChanged(String name) {
    nameSignal.value = name;
  }

  void onCityChanged(String city) {
    citySignal.value = city;
  }

  void onInfoChanged(String info) {
    infoSignal.value = info;
  }
}
