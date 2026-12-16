import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'cart_style_provider.g.dart';

@Riverpod(keepAlive: true)
class CartStyle extends _$CartStyle {
  late SharedPreferences _prefs;

  static const String _key = 'cart_style';

  @override
  Future<bool> build() async {
    _prefs = await SharedPreferences.getInstance();

    return _prefs.getBool(_key) ?? false;
  }

  Future<void> toGrid() async {
    final newValue = false;

    // Update UI immediately
    state = AsyncData(newValue);

    // Persist the new value
    await _prefs.setBool(_key, newValue);
  }

  Future<void> toList() async {
    final newValue = true;

    // Update UI immediately
    state = AsyncData(newValue);

    // Persist the new value
    await _prefs.setBool(_key, newValue);
  }
}
