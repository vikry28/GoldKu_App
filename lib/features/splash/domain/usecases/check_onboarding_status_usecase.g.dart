// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_onboarding_status_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(checkOnboardingStatusUseCase)
final checkOnboardingStatusUseCaseProvider =
    CheckOnboardingStatusUseCaseProvider._();

final class CheckOnboardingStatusUseCaseProvider
    extends
        $FunctionalProvider<
          CheckOnboardingStatusUseCase,
          CheckOnboardingStatusUseCase,
          CheckOnboardingStatusUseCase
        >
    with $Provider<CheckOnboardingStatusUseCase> {
  CheckOnboardingStatusUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'checkOnboardingStatusUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$checkOnboardingStatusUseCaseHash();

  @$internal
  @override
  $ProviderElement<CheckOnboardingStatusUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CheckOnboardingStatusUseCase create(Ref ref) {
    return checkOnboardingStatusUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CheckOnboardingStatusUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CheckOnboardingStatusUseCase>(value),
    );
  }
}

String _$checkOnboardingStatusUseCaseHash() =>
    r'af5f8337e0a0387ba5d5eb9869c0ef3dc706d887';
