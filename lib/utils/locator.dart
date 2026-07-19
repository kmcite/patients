import 'package:flutter/material.dart';

ProviderObserver? _observer = ProviderObserver();

void setupObserver([ProviderObserver? observer]) {
  _observer = observer;
}

typedef ProviderEventHandler<E extends ProviderEvent> = void Function(E event);

class ProviderObserver {
  ProviderObserver() {
    on<ProviderScopeNotFoundEvent>((_) {});
    on<ProviderRegisteredEvent>((_) {});
    on<ProviderReadEvent>((_) {});
    on<ProviderCreatedEvent>((_) {});
    on<ProviderDisposedEvent>((_) {});
    on<CircularDependencyEvent>((_) {});
  }

  final Map<Type, List<ProviderEventHandler>> _handlers = {};

  @protected
  void on<E extends ProviderEvent>(ProviderEventHandler<E> handler) {
    (_handlers[E] ??= []).add((event) => handler(event as E));
  }

  void call(ProviderEvent event) {
    final handlers = _handlers[event.runtimeType];
    if (handlers == null) return;

    for (final handler in List.of(handlers)) {
      handler(event);
    }
  }
}

sealed class ProviderEvent {
  const ProviderEvent();
}

final class ProviderScopeNotFoundEvent extends ProviderEvent {
  const ProviderScopeNotFoundEvent(this.context);

  final BuildContext context;
}

final class ProviderRegisteredEvent<T> extends ProviderEvent {
  const ProviderRegisteredEvent(this.provider);

  final Provider<T> provider;
}

final class ProviderReadEvent<T> extends ProviderEvent {
  const ProviderReadEvent(this.provider);

  final Provider<T> provider;
}

final class ProviderCreatedEvent<T> extends ProviderEvent {
  const ProviderCreatedEvent(this.provider, this.value);

  final Provider<T> provider;
  final T value;
}

final class ProviderDisposedEvent<T> extends ProviderEvent {
  const ProviderDisposedEvent(this.provider, this.value);

  final Provider<T> provider;
  final T value;
}

final class CircularDependencyEvent<T> extends ProviderEvent {
  const CircularDependencyEvent(this.provider);

  final Provider<T> provider;
}

typedef ProviderFactory<T> = T Function(Ref ref);

@immutable
final class Provider<T> {
  Provider(this._factory, {this.name}) {
    _observer?.call(ProviderRegisteredEvent(this));
  }

  final ProviderFactory<T> _factory;
  final String? name;

  @override
  String toString() => name ?? '$T';
}

Provider<T> provider<T>(
  ProviderFactory<T> factory, {
  String? name,
}) =>
    Provider(factory, name: name);

abstract interface class Ref {
  T call<T>(Provider<T> provider);
}

final class _Ref implements Ref {
  final _instances = <Provider<Object?>, Object?>{};
  final _building = <Provider<Object?>>{};

  @override
  T call<T>(Provider<T> provider) {
    _observer?.call(ProviderReadEvent(provider));

    final key = provider as Provider<Object?>;

    final existing = _instances[key];
    if (existing != null) {
      return existing as T;
    }

    if (!_building.add(key)) {
      _observer?.call(CircularDependencyEvent(provider));
      throw StateError(
        'Circular dependency detected while creating $provider.',
      );
    }

    try {
      final value = provider._factory(this);

      _instances[key] = value;

      _observer?.call(
        ProviderCreatedEvent(provider, value),
      );

      return value;
    } finally {
      _building.remove(key);
    }
  }

  void dispose() {
    final entries = List.of(_instances.entries);

    _instances.clear();

    for (final entry in entries) {
      final value = entry.value;

      if (value is Disposable) {
        value.dispose();
      }

      _observer?.call(
        ProviderDisposedEvent(entry.key, value),
      );
    }
  }
}

abstract interface class Disposable {
  void dispose();
}

extension ProviderContextExt on BuildContext {
  Ref get ref {
    final scope = getInheritedWidgetOfExactType<_InheritedProviderScope>();

    if (scope != null) {
      return scope.ref;
    }

    _observer?.call(
      ProviderScopeNotFoundEvent(this),
    );

    throw FlutterError.fromParts([
      ErrorSummary('No ProviderScope found.'),
      ErrorDescription(
        'A widget attempted to read a provider without a ProviderScope above it.',
      ),
      ErrorHint(
        'Wrap your application (or subtree) with ProviderScope.',
      ),
    ]);
  }

  T of<T>(Provider<T> provider) => ref(provider);
}

class ProviderScope extends StatefulWidget {
  const ProviderScope({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  State<ProviderScope> createState() => _ProviderScopeState();
}

final class _ProviderScopeState extends State<ProviderScope> {
  late final _Ref _ref = _Ref();

  @override
  void dispose() {
    _ref.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _InheritedProviderScope(
      ref: _ref,
      child: widget.child,
    );
  }
}

final class _InheritedProviderScope extends InheritedWidget {
  const _InheritedProviderScope({
    required this.ref,
    required super.child,
  });

  final Ref ref;

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) => false;
}
