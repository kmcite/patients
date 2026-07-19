import 'package:flutter/material.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

final settingsProvider = provider((ref) => SettingsProvider());

class SettingsProvider {
  final themeModeSignal = signal(ThemeMode.system);
  final hospitalNameSignal = signal('hospital');
  final hospitalCitySignal = signal('city');
  final hospitalInfoSignal = signal('info');

  late final darkSignal = computed(
    () => themeModeSignal.value == ThemeMode.dark,
  );
  void onHospitalNameChanged(String name) {
    hospitalNameSignal.set(name);
  }

  void onHospitalCityChanged(String name) {
    hospitalCitySignal.set(name);
  }

  void onHospitalInfoChanged(String name) {
    hospitalInfoSignal.set(name);
  }

  void onThemeModeChanged(ThemeMode? mode) {
    themeModeSignal.set(mode!);
  }

  void onThemeModeToggled() {
    themeModeSignal.set(
      themeModeSignal.value == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light,
    );
  }
}
