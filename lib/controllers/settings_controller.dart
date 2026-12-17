import 'package:flutter/foundation.dart';

import '../models/user_profile.dart';

class SettingsController extends ChangeNotifier {
  SettingsController({
    required UserProfile initialProfile,
    this._notificationsEnabled = true,
  }) : _name = initialProfile.name,
       _avatarAsset = initialProfile.avatarAsset;

  String _name;
  String _avatarAsset;
  bool _notificationsEnabled;

  String get name => _name;
  String get avatarAsset => _avatarAsset;
  bool get notificationsEnabled => _notificationsEnabled;

  void updateProfile(UserProfile profile) {
    final trimmedName = profile.name.trim();
    if (trimmedName.isEmpty) return;
    _name = trimmedName;
    _avatarAsset = profile.avatarAsset;
    notifyListeners();
  }

  void setNotificationsEnabled(bool value) {
    if (_notificationsEnabled == value) return;
    _notificationsEnabled = value;
    notifyListeners();
  }
}
