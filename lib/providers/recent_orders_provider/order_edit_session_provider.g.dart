// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_edit_session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OrderEditSessionNotifier)
const orderEditSessionProvider = OrderEditSessionNotifierProvider._();

final class OrderEditSessionNotifierProvider
    extends
        $AsyncNotifierProvider<OrderEditSessionNotifier, OrderEditSession?> {
  const OrderEditSessionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'orderEditSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$orderEditSessionNotifierHash();

  @$internal
  @override
  OrderEditSessionNotifier create() => OrderEditSessionNotifier();
}

String _$orderEditSessionNotifierHash() =>
    r'8959e57de4bb3fa6928696214954e036dfcdda7c';

abstract class _$OrderEditSessionNotifier
    extends $AsyncNotifier<OrderEditSession?> {
  FutureOr<OrderEditSession?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<OrderEditSession?>, OrderEditSession?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OrderEditSession?>, OrderEditSession?>,
              AsyncValue<OrderEditSession?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
