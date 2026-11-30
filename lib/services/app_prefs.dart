import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/startup_log.dart';

/// [SharedPreferences.getInstance] that recovers from a corrupt prefs file.
///
/// On desktop the prefs live in `shared_preferences.json` (on Windows:
/// `%APPDATA%\com.example\billing_fe\`). If the PC loses power while that
/// file is being written it can end up full of NUL bytes, and every read
/// then throws `FormatException: Unexpected character (at character 1)` —
/// which made login impossible on an outlet PC. Here the broken file is
/// kept aside as `shared_preferences.json.corrupt-<timestamp>`, removed, and
/// prefs are opened again empty (only the login session and printer choice
/// live there, so the user just logs in and picks the printer again).
Future<SharedPreferences> appPrefs() async {
  try {
    return await SharedPreferences.getInstance();
  } catch (e) {
    StartupLog.write('shared_preferences gagal dibaca: $e');
    if (kIsWeb) rethrow;

    final file = await _prefsFile();
    if (file == null || !file.existsSync()) rethrow;

    try {
      final stamp = DateTime.now().millisecondsSinceEpoch;
      file.copySync('${file.path}.corrupt-$stamp');
      file.deleteSync();
      StartupLog.write(
        'shared_preferences rusak dipindah & direset: ${file.path}',
      );
    } catch (moveError) {
      StartupLog.write('gagal mereset shared_preferences: $moveError');
      rethrow;
    }

    // getInstance() resets its cached future on failure, so this re-reads
    // from scratch and starts with empty prefs.
    return SharedPreferences.getInstance();
  }
}

Future<File?> _prefsFile() async {
  try {
    final dir = await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}shared_preferences.json');
  } catch (_) {
    return null;
  }
}
