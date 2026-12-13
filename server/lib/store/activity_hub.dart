import 'dart:async';

import 'package:dart_orpc/dart_orpc.dart';

import '../modules/activity/activity_dtos.dart';

/// Sends what happens in the kitchen to everyone watching the live feed.
///
/// Events stay in this process: a busy app can run as several copies, and
/// each copy's watchers see what that copy served. Good enough for a feed.
@Service()
final class ActivityHub {
  static const _keep = 12;

  final _live = StreamController<ActivityDto>.broadcast();
  final _recent = <ActivityDto>[];
  int _watching = 0;

  /// People with the feed open on this copy.
  int get watching => _watching;

  /// The latest events, newest last.
  List<ActivityDto> get recent => List.unmodifiable(_recent);

  void publish(ActivityDto event) {
    _recent.add(event);
    if (_recent.length > _keep) _recent.removeAt(0);
    _live.add(event);
  }

  /// [backlog] first (the newest [_keep] of it), then events as they happen,
  /// until the caller cancels.
  Stream<ActivityDto> watch(List<ActivityDto> backlog) async* {
    _watching++;
    try {
      final start = backlog.length > _keep
          ? backlog.sublist(backlog.length - _keep)
          : backlog;
      for (final event in start) {
        yield event;
      }
      yield* _live.stream;
    } finally {
      _watching--;
    }
  }
}
