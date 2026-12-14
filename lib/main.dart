import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:patients/business/settings.dart';
import 'package:patients/features/screens/authentication.dart';
import 'package:patients/utils/locator.dart';
import 'package:patients/utils/signal_observer.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:yaru/yaru.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SignalsObserver.instance = Logger();
  runApp(
    ProviderScope(
      container: ProviderContainer(),
      child: ApplicationView(),
    ),
  );
}

class ApplicationView extends SignalWidget {
  const ApplicationView({super.key});

  @override
  Widget build(context) {
    FlutterNativeSplash.remove();

    final settings = context.of(settingsProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthenticationScreen(),
      theme: yaruLight,
      darkTheme: yaruDark,
      themeMode: settings.themeMode(),
    );
  }
}
