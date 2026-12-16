import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'highlight_order_provider.g.dart';

@Riverpod(keepAlive: true)
class HighlightOrderProvider extends _$HighlightOrderProvider {
  Timer? _timer;

  @override
  String? build() {
    ref.onDispose(() => _timer?.cancel());
    return null;
  }

  void setHighLightOrderId(String? value) {
    _timer?.cancel();
    state = value;
    if (value == null) return;
    _timer = Timer(const Duration(seconds: 1), () => state = null);
  }
}
