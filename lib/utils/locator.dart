// =============================================================
// PROVIDER
// =============================================================

import 'package:flutter/widgets.dart';

typedef Create<T> = T Function(Ref ref);

abstract interface class ProviderBase {
  dynamic create(Ref ref);

  String? get name;

  bool get isFactory;
}

final class Provider<T> implements ProviderBase {
  const Provider(
    this._create, {
    this.name,
    this.isFactory = false,
  });

  final Create<T> _create;

  @override
  final String? name;

  @override
  final bool isFactory;

  @override
  T create(Ref ref) => _create(ref);

  ProviderFamily<T, A> family<A>(
    T Function(Ref ref, A arg) builder,
  ) {
    return ProviderFamily(builder);
  }

  ProviderOverride<T> overrideWithValue(T value) {
    return ProviderOverride.value(this, value);
  }

  ProviderOverride<T> overrideWith(Create<T> create) {
    return ProviderOverride.create(this, create);
  }
}

Provider<T> provider<T>(
  Create<T> create, {
  String? name,
}) {
  return Provider(create, name: name);
}

Provider<T> factory<T>(
  Create<T> create, {
  String? name,
}) {
  return Provider(
    create,
    name: name,
    isFactory: true,
  );
}

// =============================================================
// FAMILY
// =============================================================

final class ProviderFamily<T, A> {
  ProviderFamily(this._builder);

  final T Function(Ref ref, A arg) _builder;

  final _cache = <A, Provider<T>>{};

  Provider<T> call(A arg) {
    return _cache.putIfAbsent(
      arg,
      () => Provider((ref) => _builder(ref, arg)),
    );
  }
}

// =============================================================
// REF
// =============================================================

abstract interface class Ref {
  T call<T>(Provider<T> provider);

  T read<T>(Provider<T> provider);

  void invalidate(Provider provider);

  void refresh(Provider provider);
}

// =============================================================
// DISPOSABLE
// =============================================================

abstract interface class Disposable {
  void dispose();
}

// =============================================================
// OBSERVER
// =============================================================

abstract class ProviderObserver {
  void didCreate(Provider provider, Object value) {}

  void didRead(Provider provider, Object value) {}

  void didDispose(Provider provider) {}

  void didInvalidate(Provider provider) {}

  void didFail(
    Provider provider,
    Object error,
    StackTrace stackTrace,
  ) {}
}

// =============================================================
// OVERRIDES
// =============================================================

final class ProviderOverride<T> {
  ProviderOverride.value(
    this.provider,
    T value,
  ) : _value = value,
      _create = null;

  ProviderOverride.create(
    this.provider,
    Create<T> create,
  ) : _value = null,
      _create = create;

  final Provider<T> provider;

  final T? _value;

  final Create<T>? _create;
}

// =============================================================
// CONTAINER
// =============================================================

final class ProviderContainer implements Ref {
  ProviderContainer({
    this.parent,
    this.observer,
    List<ProviderOverride> overrides = const [],
  }) {
    for (final override in overrides) {
      _overrides[override.provider] = override;
    }
  }

  final ProviderContainer? parent;

  final ProviderObserver? observer;

  final _instances = <Provider, Object>{};

  final _overrides = <Provider, ProviderOverride>{};

  @override
  T call<T>(Provider<T> provider) => read(provider);

  @override
  T read<T>(Provider<T> provider) {
    final override = _overrides[provider] ?? parent?._overrides[provider];

    if (override != null) {
      if (override._value case final value?) {
        return value as T;
      }

      return override._create!(this);
    }

    if (provider.isFactory) {
      return _create(provider);
    }

    final existing = _instances[provider];

    if (existing != null) {
      observer?.didRead(provider, existing);
      return existing as T;
    }

    final value = _create(provider);

    _instances[provider] = value as Object;

    observer?.didCreate(provider, value);

    return value;
  }

  T _create<T>(Provider<T> provider) {
    try {
      return provider.create(this);
    } catch (e, s) {
      observer?.didFail(provider, e, s);
      rethrow;
    }
  }

  @override
  void invalidate(Provider provider) {
    final instance = _instances.remove(provider);

    if (instance is Disposable) {
      instance.dispose();
    }

    observer?.didInvalidate(provider);
  }

  @override
  void refresh(Provider provider) {
    invalidate(provider);
    read(provider);
  }

  ProviderContainer scope({
    List<ProviderOverride> overrides = const [],
  }) {
    return ProviderContainer(
      parent: this,
      observer: observer,
      overrides: overrides,
    );
  }

  void dispose() {
    for (final instance in _instances.values) {
      if (instance is Disposable) {
        instance.dispose();
      }
    }

    _instances.clear();
  }
}

// =============================================================
// FLUTTER
// =============================================================

class ProviderScope extends InheritedWidget {
  const ProviderScope({
    super.key,
    required this.container,
    required super.child,
  });

  final ProviderContainer container;

  static ProviderContainer of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ProviderScope>()!
        .container;
  }

  @override
  bool updateShouldNotify(ProviderScope oldWidget) =>
      container != oldWidget.container;
}

extension ProviderContext on BuildContext {
  T of<T>(Provider<T> provider) {
    return ProviderScope.of(this).read(provider);
  }
}
