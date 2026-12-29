import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// System bar style for edge-to-edge rendering: transparent bars, with icon
/// colors that contrast with the app's background.
///
/// Without this, screens that have no [AppBar] (Home, Profile, ...) fall back
/// to the platform default and can end up with white status-bar icons on the
/// cream background.
SystemUiOverlayStyle systemUiStyleFor(Brightness appBrightness) {
  final isDark = appBrightness == Brightness.dark;
  final iconBrightness = isDark ? Brightness.light : Brightness.dark;
  return SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: iconBrightness,
    // iOS only: describes the bar's background, the opposite of the icons.
    statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: iconBrightness,
  );
}
