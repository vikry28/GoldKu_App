// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gold_confirmation_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GoldConfirmationViewModel)
final goldConfirmationViewModelProvider = GoldConfirmationViewModelProvider._();

final class GoldConfirmationViewModelProvider
    extends $NotifierProvider<GoldConfirmationViewModel, GoldConfirmationData> {
  GoldConfirmationViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'goldConfirmationViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$goldConfirmationViewModelHash();

  @$internal
  @override
  GoldConfirmationViewModel create() => GoldConfirmationViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoldConfirmationData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoldConfirmationData>(value),
    );
  }
}

String _$goldConfirmationViewModelHash() =>
    r'95f4fe49ee0aa8a685d58a42e7eb0ff6a1985132';

abstract class _$GoldConfirmationViewModel
    extends $Notifier<GoldConfirmationData> {
  GoldConfirmationData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<GoldConfirmationData, GoldConfirmationData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GoldConfirmationData, GoldConfirmationData>,
              GoldConfirmationData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
