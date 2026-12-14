import 'dart:developer';

import 'package:signals_flutter/signals_flutter.dart';

class Logger extends SignalsObserver {
  @override
  void onComputedCreated<T>(Computed<T> instance) {
    final name = "CREATED][GETTER][${instance.debugLabel}";
    log('[${instance.value}]', name: name);
  }

  @override
  void onComputedUpdated<T>(Computed<T> instance, T value) {
    final name = "UPDATED][GETTER][${instance.debugLabel}";
    log('[$value]', name: name);
  }

  @override
  void onSignalCreated<T>(Signal<T> instance, T value) {
    final name = "CREATED][SIGNAL][${instance.debugLabel}";
    log('[${instance.value}]', name: name);
  }

  @override
  void onSignalUpdated<T>(Signal<T> instance, T value) {
    final name = "UPDATED][SIGNAL][${instance.debugLabel}";
    log('[$value]', name: name);
  }
}
