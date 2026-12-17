import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';
import '../models/user_profile.dart';

class AppSnapshot {
  const AppSnapshot({
    required this.profile,
    required this.tasks,
    required this.categories,
  });

  final UserProfile? profile;
  final List<Task> tasks;
  final List<String> categories;
}

class LocalAppStorage {
  static const _profileKey = 'listodo.profile';
  static const _homeStateKey = 'listodo.homeState';
  static const _defaultCategories = ['Work', 'Personal'];

  Future<void> _pendingWrite = Future<void>.value();

  Future<AppSnapshot> load() async {
    final preferences = await SharedPreferences.getInstance();
    final profileValue = preferences.getString(_profileKey);
    final homeStateValue = preferences.getString(_homeStateKey);

    final profile = profileValue == null ? null : _decodeProfile(profileValue);
    if (homeStateValue == null) {
      return AppSnapshot(
        profile: profile,
        tasks: const [],
        categories: _defaultCategories,
      );
    }

    final homeState = _decodeObject(homeStateValue, 'saved home data');
    final rawTasks = homeState['tasks'];
    final rawCategories = homeState['categories'];
    if (rawTasks is! List || rawCategories is! List) {
      throw const FormatException('Saved tasks or categories are invalid.');
    }

    return AppSnapshot(
      profile: profile,
      tasks: rawTasks
          .map((task) {
            if (task is! Map) {
              throw const FormatException('A saved task is invalid.');
            }
            return _decodeTask(Map<String, dynamic>.from(task));
          })
          .toList(growable: false),
      categories: rawCategories
          .map((category) {
            if (category is! String || category.trim().isEmpty) {
              throw const FormatException('A saved category is invalid.');
            }
            return category;
          })
          .toList(growable: false),
    );
  }

  Future<void> saveProfile(UserProfile profile) => _write(
    _profileKey,
    jsonEncode({
      'name': profile.name.trim(),
      'avatarAsset': profile.avatarAsset,
    }),
  );

  Future<void> saveHomeState(List<Task> tasks, List<String> categories) =>
      _write(
        _homeStateKey,
        jsonEncode({
          'tasks': [
            for (final task in tasks)
              {
                'id': task.id,
                'title': task.title,
                'dueDate': task.dueDate.toIso8601String(),
                'section': task.section.name,
                'category': task.category,
                'time': task.time,
                'isCompleted': task.isCompleted,
                'priority': task.priority.name,
                'shouldNotify': task.shouldNotify,
              },
          ],
          'categories': categories,
        }),
      );

  Future<void> _write(String key, String value) {
    final write = _pendingWrite.then((_) async {
      final preferences = await SharedPreferences.getInstance();
      if (!await preferences.setString(key, value)) {
        throw StateError('Unable to save local app data.');
      }
    });
    _pendingWrite = write.then<void>(
      (_) {},
      onError: (Object error, StackTrace stackTrace) {},
    );
    return write;
  }

  UserProfile? _decodeProfile(String value) {
    final profile = _decodeObject(value, 'saved profile');
    final name = profile['name'];
    final avatarAsset = profile['avatarAsset'];
    if (name is! String || name.trim().isEmpty || avatarAsset is! String) {
      throw const FormatException('Saved profile is invalid.');
    }
    return UserProfile(name: name, avatarAsset: avatarAsset);
  }

  Task _decodeTask(Map<String, dynamic> value) {
    String readString(String key) {
      final field = value[key];
      if (field is! String || field.isEmpty) {
        throw FormatException('Saved task is missing "$key".');
      }
      return field;
    }

    bool readBool(String key, {required bool fallback}) {
      final field = value[key];
      if (field == null) return fallback;
      if (field is! bool) {
        throw FormatException('Saved task "$key" is invalid.');
      }
      return field;
    }

    return Task(
      id: readString('id'),
      title: readString('title'),
      dueDate: DateTime.parse(readString('dueDate')),
      section: TaskSection.values.byName(readString('section')),
      category: readString('category'),
      time: value['time'] is String ? value['time'] as String : '02:00 AM',
      isCompleted: readBool('isCompleted', fallback: false),
      priority: TaskPriority.values.byName(
        value['priority'] is String ? value['priority'] as String : 'high',
      ),
      shouldNotify: readBool('shouldNotify', fallback: true),
    );
  }

  Map<String, dynamic> _decodeObject(String value, String description) {
    final decoded = jsonDecode(value);
    if (decoded is! Map) {
      throw FormatException('The $description could not be read.');
    }
    return Map<String, dynamic>.from(decoded);
  }
}
