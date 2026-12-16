// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'highlight_order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HighlightOrderProvider)
const highlightOrderProviderProvider = HighlightOrderProviderProvider._();

final class HighlightOrderProviderProvider
    extends $NotifierProvider<HighlightOrderProvider, String?> {
  const HighlightOrderProviderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'highlightOrderProviderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$highlightOrderProviderHash();

  @$internal
  @override
  HighlightOrderProvider create() => HighlightOrderProvider();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$highlightOrderProviderHash() =>
    r'6308453786a1b916287d83f861ea089384aac388';

abstract class _$HighlightOrderProvider extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
