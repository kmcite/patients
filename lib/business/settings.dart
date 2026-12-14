import 'package:flutter/material.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

final settingsProvider = provider((ref) => SettingsProvider());

class SettingsProvider {
  final themeMode = signal(
    ThemeMode.system,
    debugLabel: 'settings.themeMode',
  );
  final hospitalNameSignal = signal(
    'hospital',
    debugLabel: 'settings.hospitalInfo',
  );
  final hospitalCitySignal = signal(
    'city',
    debugLabel: 'settings.hospitalCity',
  );
  final hospitalInfoSignal = signal(
    'info',
    debugLabel: 'settings.hospitalInfo',
  );

  late final darkSignal = computed(
    () => themeMode.value == ThemeMode.dark,
    debugLabel: 'settings.dark',
  );

  void onThemeModeToggled() {
    themeMode.set(
      themeMode.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
    );
  }
}
