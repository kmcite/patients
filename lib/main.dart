import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:patients/business/authentication.dart';
import 'package:patients/business/settings_bloc.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:yaru/yaru.dart';

void main() async {
  SignalsObserver.instance = null;
  runApp(const ProviderScope(child: ApplicationView()));
}

class ApplicationView extends SignalWidget {
  const ApplicationView({super.key});

  @override
  Widget build(context) {
    FlutterNativeSplash.remove();

    final settings = context.of(settingsProvider);
    final authentication = context.of(authenticationProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: authentication.view(),
      theme: yaruLight,
      darkTheme: yaruDark,
      themeMode: settings.themeModeSignal.value,
    );
  }
}
