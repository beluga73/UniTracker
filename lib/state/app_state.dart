import 'package:flutter/foundation.dart';

import '../data/store.dart';
import '../models/application.dart';

class AppState extends ChangeNotifier {
  AppState(this._store);

  final Store _store;
  List<Application> _applications = [];
  List<Application> get applications => List.unmodifiable(_applications);

  Future<void> load() async {
    _applications = await _store.loadAll();
    notifyListeners();
  }

  Future<void> save(Application application) async {
    await _store.save(application);
    await load();
  }

  Future<void> delete(int id) async {
    await _store.delete(id);
    await load();
  }

  Application? byId(int id) {
    for (final application in _applications) {
      if (application.id == id) return application;
    }
    return null;
  }

  int count(ApplicationStatus status) =>
      _applications.where((a) => a.status == status).length;

  int get sent =>
      count(ApplicationStatus.applied) +
      count(ApplicationStatus.accepted) +
      count(ApplicationStatus.rejected);

  /// Deadlines still ahead for applications that have not been sent.
  List<Application> upcoming(DateTime today) {
    final result = _applications.where((a) {
      final deadline = a.deadline;
      return a.isUnsent && deadline != null && daysUntil(deadline, today) >= 0;
    }).toList();
    result.sort((a, b) => a.deadline!.compareTo(b.deadline!));
    return result;
  }
}
