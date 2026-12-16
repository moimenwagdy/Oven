// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_style_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CartStyle)
const cartStyleProvider = CartStyleProvider._();

final class CartStyleProvider extends $AsyncNotifierProvider<CartStyle, bool> {
  const CartStyleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartStyleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartStyleHash();

  @$internal
  @override
  CartStyle create() => CartStyle();
}

String _$cartStyleHash() => r'923dd0a52a0ed2d2a6205d32d637cd0c0a977fc6';

abstract class _$CartStyle extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
