library libadwaita_window_manager;

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:libadwaita_core/libadwaita_core.dart';
import 'package:window_manager/window_manager.dart';
export 'package:libadwaita_core/libadwaita_core.dart';

final _supportedPlatform =
    !kIsWeb && (Platform.isLinux || Platform.isWindows || Platform.isMacOS);

Window? get _currentWindow =>
    _supportedPlatform ? WindowManager.instance.getCurrent() : null;

void _maximizeOrRestore() {
  final window = _currentWindow;
  if (window == null) return;

  if (!window.isMaximized) {
    window.maximize();
    return;
  }

  window.unmaximize();
}

extension LibAdwWindowManager on AdwActions {
  AdwActions get windowManager => AdwActions(
    onClose: () => _currentWindow?.close(),
    onMaximize: _maximizeOrRestore,
    onMinimize: () => _currentWindow?.minimize(),
    onDoubleTap: _maximizeOrRestore,
    onHeaderDrag: () => _currentWindow?.startDragging(),
  );
}
