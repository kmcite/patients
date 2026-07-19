import 'package:hive_flutter/hive_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:patients/utils/locator.dart';

final hiveServiceProvider = provider((ref) => HiveService());

class HiveService {
  Box<dynamic>? _box;
  Future<Box<dynamic>>? _opening;

  Future<Box<dynamic>> get box async => _box ??= await (_opening ??= _open());

  Future<Box<dynamic>> _open() async {
    await Hive.initFlutter();

    final appInfo = await PackageInfo.fromPlatform();

    return Hive.openBox(appInfo.appName);
  }

  /// Current value
  Future<T?> get<T>(String key) async {
    return (await box).get(key) as T?;
  }

  /// Put value
  Future<void> put<T>(String key, T value) async {
    await (await box).put(key, value);
  }

  /// Watch a single key.
  Stream<T?> watchKey<T>(String key) async* {
    final b = await box;

    yield b.get(key) as T?;

    yield* b.watch(key: key).map((_) => b.get(key) as T?);
  }

  /// Watch every change in the box.
  Stream<BoxEvent> watch() async* {
    yield* (await box).watch();
  }

  /// Watch the whole box as a map.
  Stream<Map<dynamic, dynamic>> watchAll() async* {
    final b = await box;

    yield Map<dynamic, dynamic>.from(b.toMap());

    yield* b.watch().map((_) => Map<dynamic, dynamic>.from(b.toMap()));
  }

  Future<void> close() async {
    await _box?.close();
    _box = null;
    _opening = null;
  }
}
