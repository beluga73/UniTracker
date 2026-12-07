import 'package:flutter/foundation.dart';

import '../data/reminders.dart';
import '../data/store.dart';
import '../models/application.dart';
import '../models/reminder.dart';

class AppState extends ChangeNotifier {
  AppState(this._store, {Reminders? reminders, DateTime Function()? now})
      : _reminders = reminders,
        _now = now ?? DateTime.now;

  final Store _store;
  final Reminders? _reminders;
  final DateTime Function() _now;
  List<Application> _applications = [];
  Future<void> _scheduling = Future.value();

  /// Completes when reminders match the latest data.
  Future<void> get remindersScheduled => _scheduling;

  List<Application> get applications => List.unmodifiable(_applications);

  Future<void> load() async {
    _applications = await _store.loadAll();
    notifyListeners();
    _scheduleReminders();
  }

  /// Runs in the background, one update at a time, so that saving never waits
  /// for (or fails because of) notifications.
  void _scheduleReminders() {
    final reminders = _reminders;
    if (reminders == null) return;
    final wanted = remindersFor(_applications, _now());
    _scheduling = _scheduling.then((_) async {
      try {
        await reminders.replaceAll(wanted);
      } catch (error, stack) {
        FlutterError.reportError(
            FlutterErrorDetails(exception: error, stack: stack));
      }
    });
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

  /// Share of positive decisions among received ones, or null if none yet.
  double? get acceptanceRate {
    final accepted = count(ApplicationStatus.accepted);
    final decided = accepted + count(ApplicationStatus.rejected);
    return decided == 0 ? null : accepted / decided;
  }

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
