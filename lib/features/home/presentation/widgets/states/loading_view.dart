import 'package:flutter/material.dart';
import '../motion.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Semantics(
      label: 'جارٍ تحميل لوحة التحكم',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          for (final h in [46.0, 110.0, 220.0, 120.0])
            Enter(0, Container(
              margin: const EdgeInsets.only(bottom: 14),
              height: h,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(18)),
            )),
          const LinearProgressIndicator(),
        ]),
      ),
    );
  }
}
