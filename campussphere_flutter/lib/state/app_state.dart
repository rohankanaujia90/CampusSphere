import 'package:campussphere_client/campussphere_client.dart';
import 'package:flutter/foundation.dart';

import '../client.dart';

/// App-wide state: the signed-in student's profile and a revision counter
/// that screens watch to reload after changes made elsewhere (e.g. joining a
/// project updates the CareerCompass assessment).
class AppState {
  final profile = ValueNotifier<StudentProfile?>(null);
  final revision = ValueNotifier<int>(0);

  Future<StudentProfile?> loadProfile() async {
    profile.value = await client.profile.me();
    return profile.value;
  }

  void setProfile(StudentProfile p) => profile.value = p;

  /// Tells other tabs that shared data changed.
  void bump() => revision.value++;

  void clear() => profile.value = null;
}

final appState = AppState();
