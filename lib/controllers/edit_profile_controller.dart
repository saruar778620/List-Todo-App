import 'package:flutter/foundation.dart';

import '../models/user_profile.dart';

class EditProfileController extends ChangeNotifier {
  EditProfileController({
    required String initialName,
    required String initialAvatarAsset,
  }) : _name = initialName,
       _selectedAvatarAsset = initialAvatarAsset;

  String _name;
  String _selectedAvatarAsset;

  String get name => _name;
  String get selectedAvatarAsset => _selectedAvatarAsset;
  bool get canSave => _name.trim().isNotEmpty;

  void updateName(String name) {
    if (_name == name) return;
    _name = name;
    notifyListeners();
  }

  void selectAvatar(String avatarAsset) {
    if (_selectedAvatarAsset == avatarAsset) return;
    _selectedAvatarAsset = avatarAsset;
    notifyListeners();
  }

  UserProfile createProfile() =>
      UserProfile(name: _name.trim(), avatarAsset: _selectedAvatarAsset);
}
