import 'package:objectbox/objectbox.dart' show Store, Box;
import 'package:package_info_plus/package_info_plus.dart' show PackageInfo;
import 'package:path/path.dart' show join;
import 'package:path_provider/path_provider.dart'
    show getApplicationDocumentsDirectory;
import 'package:patients/objectbox.g.dart' show openStore;
import 'package:patients/utils/locator.dart';

final storeServiceProvider = provider((ref) => StoreService());

class StoreService {
  Store? _store;
  Future<Store>? _opening;

  /// Returns the opened store.
  Future<Store> get store async {
    if (_store != null) return _store!;

    return _opening ??= _open();
  }

  Future<Store> _open() async {
    final appInfo = await PackageInfo.fromPlatform();
    final directory = await getApplicationDocumentsDirectory();

    final store = await openStore(
      directory: join(directory.path, appInfo.appName),
    );

    _store = store;
    return store;
  }

  Future<Box<T>> box<T>() async {
    final store = await this.store;
    return store.box<T>();
  }

  Stream<List<T>> watch<T>() async* {
    final box = await this.box<T>();

    yield* box
        .query()
        .watch(triggerImmediately: true)
        .map((query) => query.find());
  }

  Future<List<T>> getAll<T>() async {
    final box = await this.box<T>();
    return await box.getAllAsync();
  }

  Future<int> put<T>(T object) async {
    final box = await this.box<T>();
    return await box.putAsync(object);
  }

  Future<bool> remove<T>(int id) async {
    final box = await this.box<T>();
    return await box.removeAsync(id);
  }

  Future<void> close() async {
    _store?.close();
    _store = null;
    _opening = null;
  }
}
