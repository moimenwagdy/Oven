import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:oven/providers/cart_provider/cart_notifier.dart';
import 'package:oven/providers/recent_orders_provider/recent_orders_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
part 'order_edit_session_provider.g.dart';

const editWindow = Duration(minutes: 5);

@immutable
class OrderEditSession {
  const OrderEditSession({required this.orderId, required this.startedAt});

  final String orderId;
  final DateTime startedAt;

  DateTime get deadline => startedAt.add(editWindow);

  Duration get remaining {
    final r = deadline.difference(DateTime.now());
    return r.isNegative ? Duration.zero : r;
  }

  bool get isExpired => !DateTime.now().isBefore(deadline);
}

@Riverpod(keepAlive: true)
class OrderEditSessionNotifier extends _$OrderEditSessionNotifier {
  static const _idKey = 'edit_session_order_id';
  static const _startKey = 'edit_session_started_at';

  Timer? _timer;
  bool _expiring = false;

  @override
  Future<OrderEditSession?> build() async {
    ref.onDispose(() => _timer?.cancel());

    // Dart timers can be late/paused in background, so recheck on resume.
    final lifecycle = AppLifecycleListener(onResume: checkExpiry);
    ref.onDispose(lifecycle.dispose);

    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString(_idKey);
    final started = DateTime.tryParse(prefs.getString(_startKey) ?? '');
    if (id == null || started == null) return null;

    final session = OrderEditSession(orderId: id, startedAt: started);
    _schedule(session); // if already expired, fires right after build
    return session;
  }

  Future<void> start(String orderId) async {
    final session = OrderEditSession(
      orderId: orderId,
      startedAt: DateTime.now(),
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_idKey, orderId);
    await prefs.setString(_startKey, session.startedAt.toIso8601String());
    state = AsyncData(session);
    _schedule(session);
  }

  /// Call after the user confirms the changes (or cancels manually).
  Future<void> finish() async {
    _timer?.cancel();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_idKey);
    await prefs.remove(_startKey);
    state = const AsyncData(null);
  }

  void checkExpiry() {
    final session = state.value;
    if (session != null && session.isExpired) _expire(session);
  }

  void _schedule(OrderEditSession session) {
    _timer?.cancel();
    _timer = Timer(session.remaining, () => _expire(session));
  }

  Future<void> _expire(OrderEditSession session) async {
    if (_expiring) return; // timer + resume can both fire
    _expiring = true;
    try {
      ref
          .read(recentOrdersListProvider.notifier)
          .updateOrderState(state.value?.orderId ?? "", "Preparing");
      ref.read(cartProvider.notifier).clearCart();
      await finish(); // last, so a failure above retries on next launch/resume
    } finally {
      _expiring = false;
    }
  }
}
