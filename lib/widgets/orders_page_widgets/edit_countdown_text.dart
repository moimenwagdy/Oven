import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oven/providers/recent_orders_provider/order_edit_session_provider.dart';

class EditCountdownText extends ConsumerStatefulWidget {
  const EditCountdownText({super.key});

  @override
  ConsumerState<EditCountdownText> createState() => _EditCountdownTextState();
}

class _EditCountdownTextState extends ConsumerState<EditCountdownText> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(orderEditSessionProvider.select((s) => s.value));
    if (session == null) return const SizedBox.shrink();

    final r = session.remaining;
    final mm = r.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = r.inSeconds.remainder(60).toString().padLeft(2, '0');

    return Text(
      '$mm:$ss',
      style: const TextStyle(
        fontFeatures: [FontFeature.tabularFigures()],
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
