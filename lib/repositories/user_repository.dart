import 'package:patients/models/user.dart';
import 'package:patients/utils/locator.dart';
import 'package:signals_flutter/signals_flutter.dart';

final userRepositoryProvider = provider((ref) => UserRepository());

class UserRepository {
  final userSignal = signal(
    User(),
    debugLabel: 'userRepository.userSignal',
  );
  var showDurationInToggler = Toggler(ShowDurationIn.values);

  void toggleShowDurationIn() {
    userSignal.set(
      userSignal.value..showDurationIn = showDurationInToggler.next(),
    );
  }

  void setJobStartedOn(DateTime selected) {
    userSignal.set(userSignal.value..jobStartedOn = selected);
  }

  void setShowDurationIn(ShowDurationIn show) {
    userSignal.set(userSignal.value..showDurationIn = show);
  }

  void setName(String name) {
    userSignal.set(userSignal.value..name = name);
  }

  ShowDurationIn get showDurationIn => showDurationInToggler();
}

class Toggler<T> {
  final List<T> _values;
  int _index;

  Toggler(List<T> values, {T? start})
    : assert(values.isNotEmpty, 'Values list cannot be empty'),
      _values = List.unmodifiable(values),
      _index = start != null ? values.indexOf(start) : 0 {
    if (_index == -1) {
      throw ArgumentError('Start value not found in values list');
    }
  }
  T get value => _values[_index];
  set value(T value) {
    _index = _values.indexOf(value);
  }

  /// Current value without advancing
  T call() => _values[_index];

  /// Advances to the next value (wraps around)
  T next() {
    _index = (_index + 1) % _values.length;
    return call();
  }
}
