import 'dart:ffi' as ffi;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final _beep = ffi.DynamicLibrary.open('user32.dll')
    .lookupFunction<ffi.Int32 Function(ffi.Uint32), int Function(int)>(
      'MessageBeep',
    );
Future<void> scanSound() async {
  try {
    if (Platform.isWindows) {
      if (_beep(0xffffffff) != 0) return;
    }
    await SystemSound.play(SystemSoundType.click);
  } catch (_) {
    // Audio availability must never affect a sale.
  }
}

/// Keyboard wedge. F8 is an optional scanner prefix when editing a payment.
class ScanInput extends StatefulWidget {
  final Widget child;
  final ValueChanged<String> onScan;
  final bool enabled;
  const ScanInput({
    super.key,
    required this.child,
    required this.onScan,
    required this.enabled,
  });
  @override
  State<ScanInput> createState() => _ScanInputState();
}

class _ScanInputState extends State<ScanInput> {
  String buffer = '';
  Duration? last;
  bool prefixed = false;
  void reset() {
    buffer = '';
    last = null;
    prefixed = false;
  }

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addEarlyKeyEventHandler(handle);
  }

  @override
  void didUpdateWidget(ScanInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.enabled) reset();
  }

  @override
  void dispose() {
    FocusManager.instance.removeEarlyKeyEventHandler(handle);
    super.dispose();
  }

  KeyEventResult handle(KeyEvent event) {
    if (!mounted ||
        !widget.enabled ||
        ModalRoute.of(context)?.isCurrent != true) {
      reset();
      return KeyEventResult.ignored;
    }
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isControlPressed ||
        keyboard.isAltPressed ||
        keyboard.isMetaPressed) {
      reset();
      return KeyEventResult.ignored;
    }
    if (last != null &&
        (event.timeStamp - last!) > const Duration(milliseconds: 350)) {
      reset();
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.f8) {
      reset();
      prefixed = true;
      last = event.timeStamp;
      return KeyEventResult.handled;
    }
    final focused = FocusManager.instance.primaryFocus?.context;
    if (!prefixed &&
        focused != null &&
        (focused.widget is EditableText ||
            focused.findAncestorWidgetOfExactType<EditableText>() != null)) {
      reset();
      return KeyEventResult.ignored;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.tab) {
      final code = buffer.trim();
      reset();
      if (code.isEmpty) return KeyEventResult.ignored;
      widget.onScan(code);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape ||
        key == LogicalKeyboardKey.backspace) {
      reset();
      return KeyEventResult.ignored;
    }
    final ch = event.character;
    if (ch == null ||
        ch.isEmpty ||
        ch.codeUnitAt(0) < 32 ||
        (ch == ' ' && buffer.isEmpty)) {
      return KeyEventResult.ignored;
    }
    last = event.timeStamp;
    if (buffer.length < 256) buffer += ch;
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
