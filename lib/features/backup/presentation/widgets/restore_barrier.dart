import 'package:flutter/material.dart';
import '../bloc/restore_session.dart';

class RestoreBarrier extends StatelessWidget {
  final RestoreSession session;
  final Widget child;
  const RestoreBarrier({super.key, required this.session, required this.child});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: session,
    builder: (context, _) {
      if (!session.locked) {
        return Stack(
          fit: StackFit.expand,
          children: [
            ExcludeSemantics(
              excluding: false,
              child: IgnorePointer(ignoring: false, child: child),
            ),
          ],
        );
      }
      final theme = Theme.of(context);
      final notice = session.notice;
      final screen = Material(
        color: theme.colorScheme.surface,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (notice == null)
                  const CircularProgressIndicator()
                else
                  Icon(
                    Icons.restart_alt,
                    size: 48,
                    color: theme.colorScheme.primary,
                  ),
                const SizedBox(height: 18),
                Text(
                  notice ?? 'جارٍ استعادة البيانات. اترك التطبيق مفتوحًا.',
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
      if (notice != null) return screen;
      return Stack(
        fit: StackFit.expand,
        children: [
          ExcludeSemantics(child: IgnorePointer(child: child)),
          screen,
        ],
      );
    },
  );
}
