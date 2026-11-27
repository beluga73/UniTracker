import '../models/application.dart';

/// Where applications are kept. The app uses SQLite, tests use memory.
abstract class Store {
  Future<List<Application>> loadAll();

  /// Inserts or updates, and returns the application with its id set.
  Future<Application> save(Application application);

  Future<void> delete(int id);
}

class MemoryStore implements Store {
  final Map<int, Application> _items = {};
  int _nextId = 1;

  @override
  Future<List<Application>> loadAll() async => _items.values.toList();

  @override
  Future<Application> save(Application application) async {
    final saved = application.copyWith(id: application.id ?? _nextId++);
    _items[saved.id!] = saved;
    return saved;
  }

  @override
  Future<void> delete(int id) async {
    _items.remove(id);
  }
}
