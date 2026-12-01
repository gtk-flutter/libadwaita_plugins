library libadwaita_nativeshell;

import 'package:flutter/widgets.dart';
import 'package:libadwaita_core/libadwaita_core.dart';
import 'package:nativeshell/nativeshell.dart';

export 'package:libadwaita_core/libadwaita_core.dart';

Future<void> _maximizeOrRestore(LocalWindow window) async {
  final flags = await window.getWindowStateFlags();
  await window.setMaximized(!flags.maximized);
}

extension LibAdwNativeshell on AdwActions {
  AdwActions nativeshell(BuildContext context) {
    final window = Window.of(context);
    return AdwActions(
      onClose: window.close,
      onMaximize: () => _maximizeOrRestore(window),
      onMinimize: () => window.setMinimized(true),
      onDoubleTap: () => _maximizeOrRestore(window),
      onHeaderDrag: window.performDrag,
    );
  }
}
